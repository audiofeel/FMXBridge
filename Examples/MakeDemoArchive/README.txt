FAExtract-Demo — два зашифрованных архива

В комплекте:
  FAExtract-Demo.iss      — демонстрационный установщик Inno Setup;
  MakeDemoArchive.ps1     — генератор двух тестовых архивов;
  Run-MakeDemoArchive.cmd — запуск генератора двойным щелчком.

Создание архивов
----------------

1. Используйте Windows x64 arc.exe из FreeArc-C:
   https://github.com/seb3773/freearc-c

   Скрипт автоматически ищет arc.exe рядом с собой в корне, в
   build\win64 или в modern. Если файл находится в другом месте,
   запустите генератор с параметром:

   .\MakeDemoArchive.ps1 -ArcExe "D:\FreeArc-C\build\win64\arc.exe"

2. Запустите Run-MakeDemoArchive.cmd или MakeDemoArchive.ps1.
   По умолчанию в каталоге Output будут созданы:

     data1.bin
     data2.bin

   Общий распакованный объём — 3 GiB, по 1.5 GiB на архив;
   всего 256 файлов, распределённых между двумя архивами.

3. FreeArc-C автоматически добавляет к имени архива расширение .arc.
   Поэтому при создании появляются data1.bin.arc и data2.bin.arc.
   После успешного создания генератор переименовывает их в data1.bin
   и data2.bin. Именно эти имена указаны в FAExtract-Demo.iss.

4. Скомпилируйте FAExtract-Demo.iss. Благодаря OutputDir=Output архивы
   будут находиться рядом с собранным установщиком.

Оба архива используют шифрование -hp и один пароль: test123.
Он задан в генераторе и в FAExtract-Demo.iss через #define Password.

Для повторной генерации с заменой имеющихся архивов используйте:

  .\MakeDemoArchive.ps1 -Force

По умолчанию генератор создаёт 3 GiB распакованных данных и использует
256 файлов. Размер набора и число файлов можно изменить параметрами
-SizeGB и -FileCount.
