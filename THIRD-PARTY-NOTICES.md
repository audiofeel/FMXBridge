# Third-party notices

FMXBridge is a mixed-source repository. The project license applies only to original code authored by `audiofeel`; it does not supersede the terms of third-party code, binaries, platform source, or external packages.

This file records the origins and licensing boundaries currently identified by the project author. It is not a substitute for each upstream project's license or the applicable vendor agreement.

## Inspirations and acknowledgement

| Project | Role in FMXBridge | Upstream terms / note |
| --- | --- | --- |
| [ISFMXFW](https://github.com/Jivanewstone/ISFMXFW) | Architectural inspiration for exposing FMX functionality to Inno Setup through a DLL. | Upstream repository is GPL-3.0. It is acknowledged as inspiration; its source is not intended to be included in FMXBridge. If code was copied or adapted, the affected portions need a separate GPL compliance review. |
| [FMXComponents](https://github.com/zhaoyipeng/FMXComponents) | Ideas and component approaches. | Upstream repository uses MIT. This is an acknowledgement of inspiration; check individual files before assuming any code is included. |
| [PicShow Components](https://www.delphiarea.com/products/delphi-components/picshow/) from Delphi Area | Inspiration for image-transition effect ideas used in `Custom/PicShow`. | No PicShow source code was copied or included in FMXBridge; the FMXBridge implementation was written independently. This is a credit for inspiration, not a vendored dependency. |

## Integrated or vendored components

### FMXAudioLib — HemulGM

- Upstream: https://github.com/HemulGM/FMXAudioLib
- Related files: selected audio-source and MP3 playback/decoding units under `Custom/AudioPlayer/Source/`. `Custom/AudioPlayer/FMXBridge.AudioPlayer.pas` contains the FMXBridge-side integration.
- License status: the upstream FMXAudioLib repository currently has no `LICENSE` file and GitHub does not identify a license for the repository. The license for FMXAudioLib-authored portions is therefore not explicitly specified by the repository. Do not assume the root FMXBridge MIT license grants rights to those portions; confirm redistribution permission with the upstream author.
- The following MP3 decoder units identify their source as translated/adapted from [minimp3](https://github.com/lieff/minimp3) by lieff and explicitly state **CC0 1.0 Universal** in their source headers: `FMXAudio.MP3.BitStream.pas`, `FMXAudio.MP3.Frame.pas`, `FMXAudio.MP3.Huffman.pas`, `FMXAudio.MP3.Layer3.pas`, `FMXAudio.MP3.ScaleFactors.pas`, and `FMXAudio.MP3.Types.pas`. Preserve those source-header notices in redistributed copies. The CC0 notice applies to the identified minimp3-derived code; it does not automatically license other FMXAudioLib-authored units.

### WindowsNotificationManager — HemulGM

- Upstream: https://github.com/HemulGM/WindowsNotificationManager
- Vendored source: `ThirdParty/WinNotificationManager/FMX.Win.NotificationManager.pas` and `ThirdParty/WinNotificationManager/FMX.Win.Notification.XML.pas`. These are copied Windows Toast notification and XML helper units from the upstream project.
- FMXBridge integration: `ThirdParty/WinNotificationManager/FMXBridge.Toast.pas` is the FMXBridge-side wrapper used by the Inno Setup `FToast` handle. It is not part of the copied upstream component.
- Upstream revision: `main` snapshot fetched for the FMXBridge integration on 2026-11-02.
- License: MIT License, Copyright (c) 2024 HemulGM. The original upstream license is included as `ThirdParty/WinNotificationManager/LICENSE`. Retain this license and the copyright/permission notice when redistributing the copied units.

### PCMAudio — HemulGM

- Upstream: https://github.com/HemulGM/PCMAudio
- Related files: selected PCM output units under `Custom/AudioPlayer/Dependencies/PCMAudio/`, used by the audio integration.
- License: MIT License, Copyright (c) 2026 HemulGM. The copied source subset does not include the upstream `LICENSE` file, so the license notice is reproduced here. Retain it with redistributed copies of the PCMAudio source.

```text
MIT License

Copyright (c) 2026 HemulGM

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

### HashLib4Pascal — Xor-el

- Upstream: https://github.com/Xor-el/HashLib4Pascal
- Vendored source: the HashLib4Pascal source files used by the hash implementation are located under `ThirdParty/HashLib/src/`.
- FMXBridge integration: `ThirdParty/HashLib/FMX.Hash.Algorithms.pas`, `ThirdParty/HashLib/FMX.HashEngine.pas`, `ThirdParty/HashLib/FMX.HashBatch.pas`, and `ThirdParty/FMXBridge.HashProc.pas` provide the FMXBridge-side algorithm registry, file-hashing and manifest-verification logic, and Inno Setup interface. These integration units are original FMXBridge code; the root FMXBridge license applies to them only to the extent that they do not include third-party code.
- License: MIT License, Copyright (c) 2016 - 2026 Ugochukwu Mmaduekwe. The full upstream license text is reproduced in the root `LICENSE` under the separate `Third-party license: HashLib4Pascal` section. It applies only to the vendored HashLib4Pascal source, not to the separately authored FMXBridge integration units. Preserve the upstream copyright and permission notice when redistributing the HashLib4Pascal source.

### FMXSVG — HemulGM

- Upstream: https://github.com/HemulGM/FMXSVG
- Third-party source: the upstream SVG parser/renderer/types/control files under `Custom/SVG/`. `Custom/SVG/FMXBridge.SVGImage.pas` is the FMXBridge adapter; the root license applies to original audiofeel-authored portions of that adapter.
- Upstream repository specifies the MIT License. Retain the original copyright and license notices in any redistributed copies of that code.

### WebP support

- Related files: `Custom/WebP/`, including `FMXBridge.WebPImage.pas` and codec/decoder/encoder units. The FMXBridge author has not been able to identify the original source repository or author of the WebP implementation. Therefore the origin and license of the vendored codec code remain unverified. The root MIT license applies to the adapter only to the extent it is original audiofeel-authored code; it does **not** cover unknown-origin implementation code. Anyone redistributing those units should establish their provenance and applicable license first; attribution updates are welcome via GitHub Issues.

### Skia4Delphi

- Upstream: https://github.com/skia4delphi/skia4delphi
- Related file: `ThirdParty/FMXBridge.Skia.pas` is the FMXBridge bridge/wrapper unit. The complete Skia4Delphi library is not vendored here; the conditional integration depends on the installed Skia4Delphi packages/units. The wrapper itself is covered by the root license to the extent that its code is original and authored by audiofeel.
- Upstream Skia4Delphi repository specifies the MIT License. That license applies to Skia4Delphi's own code, not automatically to FMXBridge's wrapper code or other included files. Retain upstream notices wherever upstream code is included.

### MfPack — FactoryX

- Upstream: https://github.com/FactoryXCode/MfPack
- Purpose in FMXBridge: the Media Foundation API declaration units used by the video playback implementation.
- Vendored MfPack-derived source: the API declaration files under `ThirdParty/MfPack/WinApi.*` and `ThirdParty/MfPack/WinApiTypes.inc`.
- FMXBridge-authored integration: `ThirdParty/MfPack/FMXBridge.VideoPlayer.pas` implements the FMXBridge `TVideoPlayer` layer using those declarations; `ThirdParty/FMXBridge.VideoBackground.pas` exposes the `FVideoBackground` wrapper built on `TVideoPlayer`. These two FMXBridge files are not represented as copied MfPack source; the root MIT license applies to their original audiofeel-authored portions only.
- License: the upstream repository provides the Mozilla Public License 2.0 (MPL-2.0). A copy of that license is included at `ThirdParty/MfPack/LICENSE`. Preserve the original copyright and license headers in the vendored source files.
- Additional upstream distribution notice: the upstream `MfPack/License.txt` and the headers in the Media Foundation source units state that non-commercial users may distribute the source only with the full header retained, and that commercial users may not distribute the source as part of their product. The upstream notice is reproduced at `ThirdParty/MfPack/UPSTREAM-LICENSE-NOTICE.txt`. This statement is additional to, and is not standard MPL-2.0 wording. Its relationship to the repository's MPL-2.0 license is not resolved here; obtain clarification from the MfPack maintainer before any commercial redistribution of the affected source. The FMXBridge MIT license does not grant permission to bypass these upstream terms.

### RadiantShapes

- Related file: `ThirdParty/FMXBridge.RadiantShapes.pas`, which is an FMXBridge wrapper and is covered by the root license to the extent that its code is original and authored by audiofeel.
- This repository contains FMXBridge wrappers/calls that reference `Radiant.Shapes`; it does **not** contain the RadiantShapes implementation. The external package and its use are subject to the applicable vendor/Embarcadero terms and any license required to obtain the package.

### Embarcadero FireMonkey platform source

- Related file: `Fix/FMX.Platform.Win.pas`.
- This is a modified copy of the Embarcadero FireMonkey Windows platform unit and retains its Embarcadero copyright and “All rights reserved” notice. It is explicitly excluded from the FMXBridge MIT license. Use and redistribution must comply with the applicable RAD Studio license and Embarcadero's distribution requirements; see [Embarcadero's Software License Requirements](https://docwiki.embarcadero.com/RADStudio/Athens/en/Software_License_Requirements).

## License for original FMXBridge code

See the root `LICENSE` file. It applies only to the original code authored by `audiofeel`, subject to the exclusions described above and in this file. No license is granted here for third-party software or components whose terms are controlled by someone else.

### Markdown4D — GDK Software

- Upstream: https://github.com/GDKsoftware/Markdown4D
- Vendored source: `ThirdParty/Markdown4D/Core/`, `ThirdParty/Markdown4D/Layout/` and `ThirdParty/Markdown4D/Fmx/`.
- Vendored version: 2.3.1 (from `Markdown4D.Version.pas`).
- FMXBridge integration: `ThirdParty/FMXBridge.Markdown.pas` adapts the FMX Viewer to the FMXBridge interface API.
- License: MIT License, Copyright (c) 2026 GDK Software. The full upstream license text is reproduced in the root `LICENSE` under the separate `Third-party license: Markdown4D` section. The vendored Markdown4D source is excluded from the FMXBridge license; the adapter is covered only to the extent that its contents are original code authored by audiofeel.

