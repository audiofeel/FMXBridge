[CmdletBinding()]
param(
    [string]$ArcExe = '',
    [string]$OutputDirectory = '',
    [ValidateRange(1, 16)]
    [int]$SizeGB = 3,
    [ValidateRange(32, 2048)]
    [int]$FileCount = 256,
    [ValidateRange(1, 64)]
    [int]$Threads = 4,
    [ValidateRange(1, 2147380000)]
    [int]$Seed = 20261218,
    [switch]$Force,
    [switch]$NoPause
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2.0

# Пароль должен совпадать с #define Password в FAExtract-Demo.iss.
$ArchivePassword = 'test123'

function Resolve-ArcExe {
    param(
        [string]$ExplicitPath,
        [Parameter(Mandatory = $true)][string]$BaseDirectory
    )

    if (-not [string]::IsNullOrWhiteSpace($ExplicitPath)) {
        if ([System.IO.Path]::IsPathRooted($ExplicitPath)) {
            $candidate = [System.IO.Path]::GetFullPath($ExplicitPath)
        }
        else {
            # Относительный путь всегда считается от каталога самого скрипта,
            # а не от текущего каталога PowerShell.
            $candidate = [System.IO.Path]::GetFullPath((Join-Path $BaseDirectory $ExplicitPath))
        }

        if (-not (Test-Path -LiteralPath $candidate -PathType Leaf)) {
            throw "Файл arc.exe не найден: $candidate"
        }
        return $candidate
    }

    # Проверяем стандартные расположения относительно самого скрипта.
    # Текущий каталог запуска и имя каталога проекта не используются.
    $candidates = @(
        (Join-Path $BaseDirectory 'arc.exe'),
        (Join-Path $BaseDirectory 'build\win64\arc.exe'),
        (Join-Path $BaseDirectory 'modern\arc.exe')
    )

    foreach ($candidate in $candidates) {
        if (Test-Path -LiteralPath $candidate -PathType Leaf) {
            return [System.IO.Path]::GetFullPath($candidate)
        }
    }

    # Если автоматический поиск не помог, предлагаем выбрать arc.exe.
    $dialog = $null
    try {
        Add-Type -AssemblyName System.Windows.Forms -ErrorAction Stop
        $dialog = New-Object System.Windows.Forms.OpenFileDialog
        $dialog.Title = 'Выберите FreeArc-C arc.exe (Windows x64)'
        $dialog.Filter = 'arc.exe|arc.exe|Исполняемые файлы (*.exe)|*.exe|Все файлы (*.*)|*.*'
        $dialog.FilterIndex = 1
        $dialog.FileName = 'arc.exe'
        $dialog.InitialDirectory = $BaseDirectory
        $dialog.CheckFileExists = $true
        $dialog.Multiselect = $false

        if ($dialog.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
            $selectedPath = [System.IO.Path]::GetFullPath($dialog.FileName)
            if ([System.IO.Path]::GetFileName($selectedPath) -ine 'arc.exe') {
                throw 'Нужно выбрать именно файл arc.exe из FreeArc-C.'
            }
            return $selectedPath
        }
    }
    catch {
        throw @"
Не удалось автоматически найти FreeArc-C arc.exe.
Выбор файла не выполнен или окно выбора недоступно.
Запустите скрипт с параметром -ArcExe и укажите полный путь к arc.exe.
Подробности: $($_.Exception.Message)
"@
    }
    finally {
        if ($null -ne $dialog) {
            $dialog.Dispose()
        }
    }

    throw 'Расположение arc.exe не выбрано. Запустите скрипт с параметром -ArcExe и укажите полный путь к файлу.'
}

function Quote-CommandArgument {
    param([Parameter(Mandatory = $true)][string]$Value)
    return '"' + $Value.Replace('"', '\"') + '"'
}

function New-FileStream {
    param([Parameter(Mandatory = $true)][string]$Path)

    return [System.IO.FileStream]::new(
        $Path,
        [System.IO.FileMode]::CreateNew,
        [System.IO.FileAccess]::Write,
        [System.IO.FileShare]::None,
        1048576,
        [System.IO.FileOptions]::SequentialScan
    )
}

function Write-BufferToSize {
    param(
        [Parameter(Mandatory = $true)][System.IO.FileStream]$Stream,
        [Parameter(Mandatory = $true)][byte[]]$Buffer,
        [Parameter(Mandatory = $true)][long]$Length
    )

    $remaining = $Length
    while ($remaining -gt 0) {
        $count = [int][Math]::Min([long]$Buffer.Length, $remaining)
        $Stream.Write($Buffer, 0, $count)
        $remaining -= $count
    }
}

function New-TextBuffer {
    param([int]$FileIndex)

    $builder = [System.Text.StringBuilder]::new(131072)
    for ($line = 0; $line -lt 1600; $line++) {
        [void]$builder.Append('File=')
        [void]$builder.Append($FileIndex.ToString('D4'))
        [void]$builder.Append('; Record=')
        [void]$builder.Append($line.ToString('D6'))
        [void]$builder.Append('; Category=InstallerDemo; Status=Completed; Message=')
        [void]$builder.Append("This is deterministic test text used to exercise archive extraction and progress reporting.")
        [void]$builder.Append("`r`n")
    }

    $source = [System.Text.Encoding]::ASCII.GetBytes($builder.ToString())
    $buffer = New-Object byte[] (1MB)
    for ($offset = 0; $offset -lt $buffer.Length; $offset += $source.Length) {
        $count = [int][Math]::Min([long]$source.Length, [long]($buffer.Length - $offset))
        [System.Buffer]::BlockCopy($source, 0, $buffer, $offset, $count)
    }
    return ,$buffer
}

function New-ArchiveSourceFile {
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [Parameter(Mandatory = $true)][long]$Length,
        [Parameter(Mandatory = $true)][string]$Kind,
        [Parameter(Mandatory = $true)][int]$FileIndex,
        [Parameter(Mandatory = $true)][int]$BaseSeed,
        [Parameter(Mandatory = $true)][byte[]]$ZeroBuffer
    )

    $stream = New-FileStream -Path $Path
    try {
        switch ($Kind) {
            'Text' {
                $buffer = New-TextBuffer -FileIndex $FileIndex
                Write-BufferToSize -Stream $stream -Buffer $buffer -Length $Length
            }

            'Pattern' {
                $buffer = New-Object byte[] (1MB)
                $random = [System.Random]::new([int]($BaseSeed + $FileIndex))
                $random.NextBytes($buffer)
                Write-BufferToSize -Stream $stream -Buffer $buffer -Length $Length
            }

            'Mixed' {
                $buffer = New-Object byte[] (2MB)
                $randomPart = New-Object byte[] (1MB)
                $patternPart = New-Object byte[] (1MB)
                $random = [System.Random]::new([int]($BaseSeed + $FileIndex))
                $patternRandom = [System.Random]::new([int]($BaseSeed + 100000 + $FileIndex))
                $random.NextBytes($randomPart)
                $patternRandom.NextBytes($patternPart)
                [System.Buffer]::BlockCopy($randomPart, 0, $buffer, 0, $randomPart.Length)
                [System.Buffer]::BlockCopy($patternPart, 0, $buffer, $randomPart.Length, $patternPart.Length)
                Write-BufferToSize -Stream $stream -Buffer $buffer -Length $Length
            }

            'Random' {
                $buffer = New-Object byte[] (1MB)
                $random = [System.Random]::new([int]($BaseSeed + $FileIndex))
                $remaining = $Length
                while ($remaining -gt 0) {
                    $random.NextBytes($buffer)
                    $count = [int][Math]::Min([long]$buffer.Length, $remaining)
                    $stream.Write($buffer, 0, $count)
                    $remaining -= $count
                }
            }

            'Zero' {
                Write-BufferToSize -Stream $stream -Buffer $ZeroBuffer -Length $Length
            }

            default {
                throw "Неизвестный тип тестового файла: $Kind"
            }
        }
    }
    finally {
        $stream.Dispose()
    }
}

function Format-Bytes {
    param([long]$Bytes)
    return ('{0:N2} GiB' -f ($Bytes / 1GB))
}

# Верхний уровень try/catch нужен, чтобы ошибки до начала генерации
# тоже отображались в окне PowerShell, а не исчезали при его закрытии.
try {

# Определяем каталог по физическому расположению .ps1-файла.
# Это не зависит от текущего каталога, из которого запущен PowerShell.
$scriptFile = $PSCommandPath
if ([string]::IsNullOrWhiteSpace($scriptFile)) {
    $scriptFile = $MyInvocation.MyCommand.Path
}
if ([string]::IsNullOrWhiteSpace($scriptFile)) {
    throw 'Скрипт должен запускаться как файл MakeDemoArchive.ps1, а не вставляться построчно в консоль PowerShell.'
}
$scriptDirectory = Split-Path -Parent ([System.IO.Path]::GetFullPath($scriptFile))

Write-Host ''
Write-Host 'FAExtract demo archive generator' -ForegroundColor Cyan
Write-Host 'Поиск FreeArc-C arc.exe...' -ForegroundColor DarkGray
$arcPath = Resolve-ArcExe -ExplicitPath $ArcExe -BaseDirectory $scriptDirectory

if ([string]::IsNullOrWhiteSpace($OutputDirectory)) {
    $outputDirectory = Join-Path $scriptDirectory 'Output'
}
elseif ([System.IO.Path]::IsPathRooted($OutputDirectory)) {
    $outputDirectory = [System.IO.Path]::GetFullPath($OutputDirectory)
}
else {
    # Относительный путь также считается от каталога самого скрипта.
    $outputDirectory = [System.IO.Path]::GetFullPath((Join-Path $scriptDirectory $OutputDirectory))
}
if (-not (Test-Path -LiteralPath $outputDirectory -PathType Container)) {
    [void](New-Item -ItemType Directory -Path $outputDirectory -Force)
}

# Итоговые имена нужны Inno Setup. FreeArc-C дописывает к переданному
# имени расширение .arc, поэтому сначала он создаст data1.bin.arc/data2.bin.arc.
$archivePaths = @(
    (Join-Path $outputDirectory 'data1.bin'),
    (Join-Path $outputDirectory 'data2.bin')
)
$arcOutputPaths = @($archivePaths | ForEach-Object { $_ + '.arc' })
$allArchivePaths = @($archivePaths) + @($arcOutputPaths)
$existingArchives = @($allArchivePaths | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf })
if (($existingArchives.Count -gt 0) -and (-not $Force)) {
    throw ('Тестовые архивы или промежуточные файлы уже существуют:' + [Environment]::NewLine +
        ($existingArchives -join [Environment]::NewLine) + [Environment]::NewLine +
        'Для замены запустите скрипт с параметром -Force.')
}
foreach ($archivePath in $existingArchives) {
    Remove-Item -LiteralPath $archivePath -Force
}

$totalBytes = [long]$SizeGB * 1GB
$fileSize = [long][Math]::Floor($totalBytes / $FileCount)
$remainder = $totalBytes - ($fileSize * $FileCount)
$zeroBuffer = New-Object byte[] (1MB)
$firstArchiveFileCount = [int][Math]::Ceiling($FileCount / 2.0)
$secondArchiveFileCount = $FileCount - $firstArchiveFileCount

$workRoot = Join-Path ([System.IO.Path]::GetTempPath()) ('FAExtract-Demo-' + [Guid]::NewGuid().ToString('N'))
$corpusRoot = Join-Path $workRoot 'Corpus'
$listFile1 = Join-Path $workRoot 'data1-files.lst'
$listFile2 = Join-Path $workRoot 'data2-files.lst'
[void](New-Item -ItemType Directory -Path $corpusRoot -Force)

Write-Host ''
Write-Host ('FreeArc-C:      {0}' -f $arcPath)
Write-Host ('Output folder:  {0}' -f $outputDirectory)
Write-Host ('Unpacked size:  {0} total, split between both archives' -f (Format-Bytes $totalBytes))
Write-Host ('Files:          {0} total ({1} + {2})' -f $FileCount, $firstArchiveFileCount, $secondArchiveFileCount)
Write-Host 'Encryption:     -hp (same password for both archives)'
Write-Host ('Compression:    -nobitexact -m5 -mt{0} -hp' -f $Threads)
Write-Host ''

$relativeFiles1 = New-Object System.Collections.Generic.List[string]
$relativeFiles2 = New-Object System.Collections.Generic.List[string]
$createdBytes1 = [long]0
$createdBytes2 = [long]0
try {
    for ($i = 0; $i -lt $FileCount; $i++) {
        if ($i -lt $firstArchiveFileCount) {
            $archiveNumber = 1
            $localIndex = $i
            $localCount = $firstArchiveFileCount
        }
        else {
            $archiveNumber = 2
            $localIndex = $i - $firstArchiveFileCount
            $localCount = $secondArchiveFileCount
        }

        # В каждом архиве одинаковое распределение типов данных, чтобы оба
        # проверяли распаковку на текстовых, повторяющихся и случайных данных.
        $groupPosition = [int][Math]::Floor(($localIndex * 256.0) / $localCount)
        if ($groupPosition -lt 64) { $kind = 'Text' }
        elseif ($groupPosition -lt 128) { $kind = 'Pattern' }
        elseif ($groupPosition -lt 176) { $kind = 'Mixed' }
        elseif ($groupPosition -lt 208) { $kind = 'Random' }
        else { $kind = 'Zero' }

        $folder = Join-Path $corpusRoot $kind
        if (-not (Test-Path -LiteralPath $folder -PathType Container)) {
            [void](New-Item -ItemType Directory -Path $folder -Force)
        }

        $name = '{0}_{1:D4}.bin' -f $kind, ($i + 1)
        if ($kind -eq 'Text') { $name = '{0}_{1:D4}.txt' -f $kind, ($i + 1) }
        $filePath = Join-Path $folder $name
        $thisLength = $fileSize
        if ($i -eq ($FileCount - 1)) { $thisLength += $remainder }

        New-ArchiveSourceFile -Path $filePath -Length $thisLength -Kind $kind `
            -FileIndex ($i + 1) -BaseSeed $Seed -ZeroBuffer $zeroBuffer

        $relative = $kind + '\' + $name
        if ($archiveNumber -eq 1) {
            $relativeFiles1.Add($relative)
            $createdBytes1 += $thisLength
        }
        else {
            $relativeFiles2.Add($relative)
            $createdBytes2 += $thisLength
        }

        $percent = [int](($i + 1) * 100 / $FileCount)
        Write-Progress -Activity 'Создание тестового набора' `
            -Status ('Файл {0}/{1}: {2}' -f ($i + 1), $FileCount, $relative) `
            -PercentComplete $percent
    }
    Write-Progress -Activity 'Создание тестового набора' -Completed

    [System.IO.File]::WriteAllLines($listFile1, $relativeFiles1.ToArray(), [System.Text.Encoding]::ASCII)
    [System.IO.File]::WriteAllLines($listFile2, $relativeFiles2.ToArray(), [System.Text.Encoding]::ASCII)

    Write-Host ('data1.bin: {0} файлов; {1}' -f $relativeFiles1.Count, (Format-Bytes $createdBytes1)) -ForegroundColor Green
    Write-Host ('data2.bin: {0} файлов; {1}' -f $relativeFiles2.Count, (Format-Bytes $createdBytes2)) -ForegroundColor Green
    Write-Host ''

    $archiveJobs = @(
        [pscustomobject]@{ Name = 'data1.bin'; Path = $archivePaths[0]; ArcPath = $arcOutputPaths[0]; ListFile = $listFile1; FileCount = $relativeFiles1.Count; Bytes = $createdBytes1 },
        [pscustomobject]@{ Name = 'data2.bin'; Path = $archivePaths[1]; ArcPath = $arcOutputPaths[1]; ListFile = $listFile2; FileCount = $relativeFiles2.Count; Bytes = $createdBytes2 }
    )

    foreach ($job in $archiveJobs) {
        Write-Host ('Создание {0} с шифрованием...' -f $job.Name) -ForegroundColor Cyan

        $workArc = Join-Path $workRoot ('ArcTemp' + $job.Name.Substring(4, 1))
        [void](New-Item -ItemType Directory -Path $workArc -Force)

        $psi = New-Object System.Diagnostics.ProcessStartInfo
        $psi.FileName = $arcPath
        $psi.WorkingDirectory = $corpusRoot
        $psi.UseShellExecute = $false
        $psi.CreateNoWindow = $false
        $psi.Arguments = @(
            'a',
            '-nobitexact',
            '-m5',
            ('-mt' + $Threads),
            '-hp',
            (Quote-CommandArgument $ArchivePassword),
            (Quote-CommandArgument ('-w' + $workArc)),
            (Quote-CommandArgument $job.Path),
            (Quote-CommandArgument ('@' + $job.ListFile))
        ) -join ' '

        $process = New-Object System.Diagnostics.Process
        $process.StartInfo = $psi
        if (-not $process.Start()) {
            throw ('Не удалось запустить FreeArc-C для создания ' + $job.Name)
        }
        $process.WaitForExit()
        $exitCode = $process.ExitCode
        $process.Dispose()

        if ($exitCode -ne 0) {
            throw "FreeArc-C завершился с кодом $exitCode при создании $($job.Name). Временный корпус оставлен: $corpusRoot"
        }

        if (-not (Test-Path -LiteralPath $job.ArcPath -PathType Leaf)) {
            throw ('FreeArc-C завершился без ошибки, но созданный файл не найден: ' + $job.ArcPath)
        }

        if (Test-Path -LiteralPath $job.Path) {
            throw ('Итоговый файл уже существует, переименование отменено: ' + $job.Path)
        }

        # Убираем автоматически добавленное FreeArc-C расширение .arc.
        Move-Item -LiteralPath $job.ArcPath -Destination $job.Path

        if (-not (Test-Path -LiteralPath $job.Path -PathType Leaf)) {
            throw ('Не удалось получить итоговый архив: ' + $job.Path)
        }

        $archive = Get-Item -LiteralPath $job.Path
        Write-Host ('Создан {0}: {1}; файлов: {2}; распакованный объём: {3}' -f `
            $job.Name, (Format-Bytes $archive.Length), $job.FileCount, (Format-Bytes $job.Bytes)) -ForegroundColor Green
    }

    Write-Host ''
    Write-Host 'Оба зашифрованных архива успешно созданы.' -ForegroundColor Green
    Write-Host ('Архив 1: {0}' -f $archivePaths[0])
    Write-Host ('Архив 2: {0}' -f $archivePaths[1])
    Write-Host ('Общий распакованный объём: {0}' -f (Format-Bytes ($createdBytes1 + $createdBytes2)))
    Write-Host ''
    Write-Host 'Итоговые файлы готовы для FAExtract и Inno Setup.' -ForegroundColor Yellow

    Remove-Item -LiteralPath $workRoot -Recurse -Force
}
catch {
    Write-Progress -Activity 'Создание тестового набора' -Completed
    foreach ($archivePath in $allArchivePaths) {
        if (Test-Path -LiteralPath $archivePath -PathType Leaf) {
            Remove-Item -LiteralPath $archivePath -Force -ErrorAction SilentlyContinue
        }
    }
    if (Test-Path -LiteralPath $workRoot) {
        Write-Warning ('Временные исходные данные сохранены для диагностики: ' + $workRoot)
    }
    throw
}

}
catch {
    Write-Host ''
    Write-Host 'ОШИБКА ПРИ СОЗДАНИИ ТЕСТОВЫХ АРХИВОВ' -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red

    if (-not [string]::IsNullOrWhiteSpace($_.ScriptStackTrace)) {
        Write-Host ''
        Write-Host $_.ScriptStackTrace -ForegroundColor DarkGray
    }

    if (-not $NoPause) {
        [void](Read-Host 'Нажмите Enter, чтобы закрыть это окно')
    }
    return
}

if (-not $NoPause) {
    [void](Read-Host 'Готово. Нажмите Enter, чтобы закрыть это окно')
}
