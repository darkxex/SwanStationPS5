# Third-party notices

## Credits and acknowledgements

| Project | Role |
| --- | --- |
| [ps5-payload-dev/sdk](https://github.com/ps5-payload-dev/sdk) | Public PS5 headers, libc++ headers, sysroot, and Clang target support |
| [ps5-payload-dev/pacbrew-repo](https://github.com/ps5-payload-dev/pacbrew-repo) | Optional prebuilt PS5 ports and static libraries |
| [SvenGDK/SharpProspero](https://github.com/SvenGDK/SharpProspero) | Source of the ELF converter and FSELF writer in `tooling/native/` (GPL-3.0) |
| [SvenGDK/UFS2Tool](https://github.com/SvenGDK/UFS2Tool) | Optional UFS2 `.ffpkg` generation |
| [PSBrew/MkPFS](https://github.com/PSBrew/MkPFS) | Optional compressed `.ffpfsc` generation |
| [sinajet/PSFFPKG](https://github.com/sinajet/PSFFPKG) | Public `.ffpkg` procedure used as a format reference |
| [LLVM/Clang](https://github.com/llvm/llvm-project) | Native compiler |
| [GoogleTest](https://github.com/google/googletest) | Pinned host-only C++ unit-test framework |
| [zlib](https://zlib.net/) | Pinned source-built compression library used by the host FSELF tool |
| [Microsoft DirectXTex](https://github.com/microsoft/DirectXTex) | `texconv` presentation-image preparation |
| [FFmpeg](https://ffmpeg.org/) | Developer-supplied selection-audio preparation |
| [ShadowMountPlus](https://github.com/drakmor/ShadowMountPlus) | Directory-style deployment and hardware validation |
| [ArkSama/PS5-Lapy-JB-Daemon](https://github.com/ArkSama/PS5-Lapy-JB-Daemon) | Original Lapy project and owned-root design |
| [sodaraptor: Hypnagogia 無限の夢 Boundless Dreams Jewel Case](https://sketchfab.com/3d-models/hypnagogia-boundless-dreams-jewel-case-20e4780167b6441fb364060c79870378) | The 3D jewel case of the shelf (`assets/psx_case_NTSC.obj` and the textures made from its atlases by `tools/make_case_textures.py`), CC-BY 4.0; each game's cover replaces the printed art |
| [mpereiraesaa/PS5-Lapy-JB-Daemon](https://github.com/mpereiraesaa/PS5-Lapy-JB-Daemon) | Exact-title one-shot helper and cooperative elevation protocol |

## Emulation cores shipped

SwanStationPS5 ships **one** emulation core:

| Core | Upstream | License | Notes |
| --- | --- | --- | --- |
| SwanStation (libretro) | [libretro/swanstation](https://github.com/libretro/swanstation), a fork of [DuckStation](https://github.com/stenzek/duckstation) | GPL-3.0 (`third_party/swanstation/LICENSE`) | PlayStation 1. Built from source into the app |

No other core is included, and no non-commercial-licensed core is shipped. SwanStationPS5 is free and has no paid features, ads or in-app purchases.

## Native build dependencies

The application build uses LLVM/Clang/lld, zlib 1.3.2, and the public
[PS5 payload SDK](https://github.com/ps5-payload-dev/sdk). The bootstrapper
downloads SDK v0.42 after verifying SHA-256
`8cfbc7cd5811e719eb4f0c47eea668d3dc7b40bc8ab11c4a5031d40c23ec02da`.
It downloads zlib 1.3.2 from the upstream source archive after verifying
SHA-256 `bb329a0a2cd0274d05519d61c667c062e06990d72e125ee2dfa8de64f0119d16`
and compiles its static archive locally. Both dependencies remain under ignored
`.deps/native/`, retain their upstream licenses, and are not distributed by
this repository. No Sony SDK file is included.

Target C++ compilation uses the LLVM libc++ headers distributed by the public
SDK. Those headers retain the Apache-2.0 WITH LLVM-exception license recorded
upstream. The application does not redistribute or dynamically load the
complete libc++ or libc++abi archives.

The PS5 ELF converter and FSELF writer in `tooling/native/` are derived from
[SharpProspero](https://github.com/SvenGDK/SharpProspero), Copyright (C) 2026
SvenGDK, GPL-3.0, and were translated to C++ and modified by BlackBearReloaded.

## Host test dependency

The host unit-test target downloads
[GoogleTest](https://github.com/google/googletest) 1.17.0 after verifying
SHA-256 `65fab701d9829d38cb77c14acdc431d2108bfdbf8979e40eb8ae567edf10b27c`.
It remains under ignored `.deps/test/`, retains its BSD-3-Clause license, and
is not linked into any PS5 application, runtime, or package artifact.

## Optional PS5-Lapy-JB-Daemon integration

The sandbox-elevation build fetches
[mpereiraesaa's PS5-Lapy-JB-Daemon](https://github.com/mpereiraesaa/PS5-Lapy-JB-Daemon)
at commit `57fcc19b7f57e46c823d6f2a6c6233ebf3288079`, invokes its unmodified
`owned-helper` target for the selected application's exact title and packages
the generated helper ELF with Lapy's MIT license. The shared protocol header
published upstream is LGPL-2.1-or-later; this repository's application-side
wire implementation is GPL-3.0-or-later.

Lapy was created by
[ArkSama / Team PHU](https://github.com/ArkSama/PS5-Lapy-JB-Daemon). Credit
belongs to ArkSama, mpereiraesaa and the Lapy contributors. No Lapy kernel
source is copied or modified here.

The helper build also uses the pinned `ps5log/1` header from
[mpereiraesaa/ps5-agc-gears](https://github.com/mpereiraesaa/ps5-agc-gears/tree/1ae1f9182abd2770c131b97419034fb85173c2dc/native/ps5log),
GPL-3.0-or-later, and the official PS5 Payload SDK v0.50 with the CRT of commit
`dfcd88c5`. The disc daemon payload and the self-update helper are built with
that SDK too. Those build inputs remain under ignored `.deps/lapy/`; the normal
application toolchain remains the separately pinned Payload SDK v0.42.

## Optional PacBrew dependencies

When selected through `PACBREW_*` build variables, the build downloads the prebuilt ports image
from [ps5-payload-dev/pacbrew-repo](https://github.com/ps5-payload-dev/pacbrew-repo)
release `v0.40.2`, verifies its published SHA-256, and extracts only the
`target/user/homebrew` prefix under ignored `.deps/pacbrew/`. It does not
replace the pinned SDK or install files globally. PacBrew recipes and every
linked third-party library retain their upstream licenses; applications must
review those terms before redistribution.

The update-check example (`make update-check-example`) selects `libcurl`, which
statically links these PacBrew libraries into the example title. Its build
output stays under ignored `dist/` and is not distributed by this repository; an
application that ships the update check ships them and must carry their notices:

| Component | Version in PacBrew v0.40.2 | License |
| --- | --- | --- |
| [libcurl](https://curl.se/) | 8.18.0 | curl license (MIT/X derivative) |
| [OpenSSL](https://www.openssl.org/) | 3.5.2 | Apache License 2.0 |
| [zlib](https://zlib.net/) | 1.3.2 | zlib license |
| [zstd](https://github.com/facebook/zstd) | 1.5.6 | BSD-3-Clause (dual-licensed with GPL-2.0) |
| [libpsl](https://github.com/rockdaboot/libpsl) | 0.21.5 | MIT; built-in Public Suffix List data MPL-2.0 |

`examples/update-check/console_curl.c`, which makes these libraries run in a
native title, is original BlackBearReloaded code (GPL-3.0-or-later), taken from
the ProsperoRadio and ProsperoLichess projects. Its `gmtime_r` follows Howard
Hinnant's public-domain `civil_from_days` algorithm.

## Vendored miniz

`third_party/miniz/` holds [miniz](https://github.com/richgel999/miniz) 3.0.2
(commit `293d4db1b7d0ffee9756d035b9ac6f7431ef8492`), MIT, unmodified, with its
`LICENSE`; `SOURCE.json` records each file's SHA-256. Only the self-update
helper (`examples/self-update-helper`) and its host test link it; an
application that ships that helper ships miniz and must carry its notice. The
helper's archive validation and file helpers are original BlackBearReloaded
code (GPL-3.0-or-later), taken from the ProsperoStore project.

## NTFS reader

`src/ntfs/` (`ntfs.c`, `bdev.c`, `part.c`, `utf.c` and their headers) is the
read-only NTFS reader of [abcde6543/PS5-NTFS-BROWSER](https://github.com/abcde6543/PS5-NTFS-BROWSER),
GPL-3.0-or-later, without its writing code, and with its internal symbols
prefixed `nt_`. `src/ntfs/ntfsfs.cpp` is original code that serves the volumes
to the app under `/ntfs`.

## Optional UFS2Tool dependency

When `.ffpkg` output is requested, the platform bootstrapper fetches
[SvenGDK/UFS2Tool](https://github.com/SvenGDK/UFS2Tool) at commit
`b5307a60d5b4e3a68ba680e0e33cfadf05017c77` into the ignored
`.deps/UFS2Tool` cache and builds it with the host .NET SDK. UFS2Tool is
BSD-2-Clause software and is not distributed by this repository.

## Optional MkPFS dependency

When `.ffpfsc` output is requested, the platform bootstrapper fetches
[PSBrew/MkPFS](https://github.com/PSBrew/MkPFS) at commit
`6cb8313dfe0c988ac52617794553f343243d3a56` into the ignored `.deps/MkPFS`
cache and installs its Python dependencies into an ignored virtual environment
there. MkPFS and its dependencies retain their own licenses and are not
distributed by this repository.

## Independently authored runtime shim

`tooling/native/libc_builder.cpp` and the manifests under
`tooling/native/runtime/` are independently authored for this project and
licensed under GPL-3.0-or-later. The generated `runtime/libc.prx` contains
project-authored compatibility stubs, startup code, and semantic loader
metadata. It contains no Sony runtime implementation.

Original ps5-native-app-boilerplate code is Copyright (C) 2026
BlackBearReloaded and licensed under GPL-3.0-or-later. Source and script files
carry matching SPDX identifiers.

## Original presentation assets

The BlackBear icon, selection artwork, and default selection track
`sce_sys/snd0.at9` are original assets supplied by BlackBearReloaded, Copyright
(C) 2026 BlackBearReloaded, and distributed under GPL-3.0-or-later. The track
is titled `Night Drive`.

No proprietary runtime module, encryption key, or game file is included.

## SwanStationPS5 additions

| Component | Use | License |
| --- | --- | --- |
| [PSSwanStation](https://github.com/Press5elect/PSSwanStation) by Press5elect and Crux2 | the hardware renderer of the SwanStation core: accurate blending with the fragment shader interlock, closing the gaps between polygons, exact lines and HD texture blocks (`tools/patches/SSPS5.patch`) | GPL-3.0-or-later |
| [stb_image, stb_truetype](https://github.com/nothings/stb) | cover decoding, font rendering (`third_party/stb`) | Public domain / MIT |
| [Inter](https://github.com/rsms/inter) | interface font (`assets/fonts`) | SIL Open Font License 1.1 (`assets/fonts/OFL.txt`) |
| [xlenore/psx-covers](https://github.com/xlenore/psx-covers) | cover art, downloaded at runtime by serial; not bundled | see that repository |
| [libretro-database](https://github.com/libretro/libretro-database) | `.cht` cheat files, installed by `tools/SwanStationPS5_sync.py`; not bundled | see that repository |
| [libnfs](https://github.com/sahlberg/libnfs) 18.0.0 by Ronnie Sahlberg, with the console configuration and fixes of [tutifrutas/SwanStationPS5](https://github.com/tutifrutas/SwanStationPS5) (itself from [PS5SX2](https://github.com/Swordpdf/PS5SX2) by Swordpdf) | NFS client for games on NFS servers (`third_party/libnfs`, built by `tools/build-libnfs.sh`; the app's own layer is `src/nfs`) | LGPL-2.1-or-later, its protocol files BSD-2-Clause |
| [rcheevos](https://github.com/RetroAchievements/rcheevos) v12.5.0 | RetroAchievements client (`third_party/rcheevos`) | MIT |
| [SDL2](https://www.libsdl.org/) (PacBrew port) | events, controllers, audio, software renderer | zlib |
| [dlmalloc](https://gee.cs.oswego.edu/dl/html/malloc.html) 2.8.6 by Doug Lea | allocator for the direct-memory heap (`third_party/dlmalloc`) | Public domain (CC0) |
| [RetroAchievements](https://retroachievements.org) | achievement sets and accounts, used online; not bundled | service terms of retroachievements.org |
| [Noto Sans JP](https://github.com/notofonts/noto-cjk) (subset by `tools/make_jp_font.py`) | Japanese interface text (`assets/fonts/NotoSansJP-SwanStationPS5.ttf`) | SIL Open Font License 1.1 (`assets/fonts/OFL-NotoSansJP.txt`) |
| [Tabler Icons](https://tabler.io/icons) 3.31.0 (subset by `tools/make_icon_font.py`) | interface icons (`assets/fonts/tabler-SwanStationPS5.ttf`) | MIT (`assets/fonts/LICENSE-tabler-icons.txt`) |
| [QR Code generator](https://www.nayuki.io/page/qr-code-generator-library) by Project Nayuki | the phone page QR code (`third_party/qrcodegen`) | MIT |
| [lcd3x](https://github.com/libretro/slang-shaders) by Gigaherz | the LCD3x shader, ported to GLSL in `src/platform/vk/shaders/lcd3x.frag` | Public domain |
| [crt-royale](https://github.com/libretro/slang-shaders) (crt-royale-fast) by TroggleMonkey, adapted by Hyllian | the CRT Royale Fast shader, compiled to SPIR-V by `tools/make-royale.py` (`third_party/crt-royale`) | GPL-2.0-or-later (`third_party/crt-royale/LICENSE.TXT`) |
| [crt-royale](https://github.com/libretro/slang-shaders) by TroggleMonkey (the full preset, with his MIT-licensed blur and gamma includes) | the CRT Royale shader, compiled to SPIR-V by `tools/make-crt.py` (`third_party/crt-shaders`); the vertex stage of its two halation blurs was finished by hand, as the libretro copy is half converted from Cg | GPL-2.0-or-later (`third_party/crt-shaders/crt/shaders/crt-royale/LICENSE.TXT`), MIT (the includes) |
| [newpixie-crt](https://github.com/libretro/slang-shaders) by Mattias Gustavsson, adapted to slang by hunterk | the CRT Newpixie shader (`third_party/crt-shaders`) | MIT or Unlicense, as the shader's own header says |
| [crt-hyllian](https://github.com/libretro/slang-shaders) and its NTSC-Adaptive-Lite pass, by Hyllian (the latter based on Themaister's NTSC shader) | the CRT Hyllian NTSC shader (`third_party/crt-shaders`) | MIT (Hyllian's headers) |
| [crt-mattias](https://www.shadertoy.com/view/lsB3DV) by Mattias, adapted to slang in libretro's slang-shaders | the CRT Mattias shader (`third_party/crt-shaders`) | see the libretro/slang-shaders repository (license to be confirmed) |
| [crt-lottes](https://github.com/libretro/slang-shaders) by Timothy Lottes, as shipped with Apotris | the CRT Lottes shader, ported to Vulkan GLSL in `src/platform/vk/shaders/crt_lottes.frag` | Public domain |
| [crt-pi](https://github.com/libretro/glsl-shaders) by davej, as shipped with Apotris | the CRT Pi shader, ported to Vulkan GLSL in `src/platform/vk/shaders/crt_pi.frag` | GPL-2.0-or-later |
| [zfast_lcd](https://github.com/libretro/glsl-shaders) by Greg Hogan (SoltanGris42), as shipped with Apotris | the zfast LCD shader, ported to Vulkan GLSL in `src/platform/vk/shaders/zfast_lcd.frag` | GPL-2.0-or-later |
| [MMPX](https://casual-effects.com/research/McGuire2021PixelArt/) by Morgan McGuire and Mara Gagiu, and MMPX 3.0 and MMPX 3.2 by [crashGG](https://github.com/crashGG) | the MMPX Basic, MMPX 3.0 and MMPX 3.2 texture filters, as GLSL compiled to SPIR-V (`tools/patches`, `data/shaders/vulkan/batch_textured_mmpx*.frag.glsl`) | MIT |
| [NTSC shaders](https://github.com/libretro/slang-shaders) (ntsc/shaders/maister) by Hans-Kristian Arntzen (Themaister) | the four NTSC presets (320px / 256px, S-Video / composite), compiled to SPIR-V by `tools/make-ntsc.py` (`third_party/ntsc`) | see the libretro/slang-shaders repository (license to be confirmed) |
| [AMD FidelityFX Super Resolution 1](https://github.com/GPUOpen-Effects/FidelityFX-FSR) (EASU and RCAS), in the libretro [slang-shaders](https://github.com/libretro/slang-shaders) port (`edge-smoothing/fsr`) | the FSR 1 shader, compiled to SPIR-V by `tools/make-ntsc.py` (`third_party/fsr`) | MIT (AMD's headers in `third_party/fsr/shaders`), Unlicense (the port) |
| Frame interpolation from [PS5SX2](https://github.com/Swordpdf/PS5SX2) by Swordpdf (from his RPCS3-PS5 / ps5-framegen), as integrated in [PSXS5](https://github.com/SynoPiia/PSXS5) by SynoPiia | frame interpolation on Vulkan (`third_party/framegen`, built by `tools/build-framegen.sh`) | GPL-3.0-or-later |
| [ps-disc-detect](https://github.com/Al-Azif/ps-disc-detect) by Al-Azif, and the disc code of [PS5SX2](https://github.com/Swordpdf/PS5SX2) by Swordpdf (itself based on a PR by Heyde Moura) | the way the disc installation reaches the CD drive through CAM and dumps a CD to `.bin`/`.cue` (`src/cdscsi.c`, `src/discimport.c`, and the disc daemon payload, `payload/discd.c`, which starts the app the way PS5SX2's `disc_launch.c` does; written for SwanStationPS5 following their approach) | GPL-3.0 / GPL-3.0-or-later |
| [AMD FidelityFX SDK](https://github.com/GPUOpen-LibrariesAndSDKs/FidelityFX-SDK) 2.3.0 (FSR 3 optical flow and frame interpolation) | the frame interpolation shaders (`third_party/framegen/framegen`) | MIT (`third_party/framegen/framegen/LICENSE.txt`) |

## 3D jewel case

This work is based on "Hypnagogia 無限の夢 Boundless Dreams Jewel Case"
(https://sketchfab.com/3d-models/hypnagogia-boundless-dreams-jewel-case-20e4780167b6441fb364060c79870378) by
sodaraptor (https://sketchfab.com/sodaraptor), licensed under CC-BY-4.0 (http://creativecommons.org/licenses/by/4.0/).
The model and its textures were adapted: the printed area of the lid (its art and the black banner) is cut out, so each
game's own cover shows in its place, and the titles and the PAL box on the edges were removed; the rest of the case (the
plastic, the ribs, the black edges) is the model's.
