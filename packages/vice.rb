require 'buildsystems/autotools'

class Vice < Autotools
  description 'Emulates the C64, the C64DTV, the C128, the VIC20, practically all PET models, the PLUS4 and the CBM-II (aka C610/C510).'
  homepage 'https://vice-emu.sourceforge.io/'
  version '3.11'
  license 'GPL-2.0'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://downloads.sourceforge.net/project/vice-emu/releases/vice-#{version}.tar.gz"
  source_sha256 'e1a01e74b277e651b18a15a51d9a9c635bc976ce76ce678ca0009a1739250c96'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '851b4fb248ea6089c97a488f1413f923c34fde256f146d563df7ebf7e859c8e5',
     armv7l: '851b4fb248ea6089c97a488f1413f923c34fde256f146d563df7ebf7e859c8e5',
     x86_64: 'b858ab3df7b5552ae26cff7158b7125f2f7a8768008262fb13b4a585534f0419'
  })

  depends_on 'alsa_lib' => :executable
  depends_on 'at_spi2_core' => :executable
  depends_on 'cairo' => :executable
  depends_on 'curl' => :executable
  depends_on 'desktop_file_utils' => :executable
  depends_on 'dos2unix' => :build
  depends_on 'flac' => :executable
  depends_on 'fontconfig' => :executable
  depends_on 'gcc_lib' => :executable
  depends_on 'gdk_pixbuf' => :executable
  depends_on 'glew' => :executable
  depends_on 'glib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'gtk3' => :executable
  depends_on 'harfbuzz' => :executable
  depends_on 'icoutils' => :executable
  depends_on 'libbsd' => :executable
  depends_on 'libcap' => :executable
  depends_on 'libevdev' => :executable
  depends_on 'libglu' => :executable
  depends_on 'libglvnd' => :executable
  depends_on 'libiconv' => :executable
  depends_on 'libpng' => :executable
  depends_on 'libusb' => :executable
  depends_on 'libx11' => :executable
  depends_on 'mpg123' => :executable
  depends_on 'opencbm' => :executable
  depends_on 'pango' => :executable
  depends_on 'pulseaudio' => :executable
  depends_on 'xa' => :build
  depends_on 'xdg_utils' => :logical
  depends_on 'zlib' => :executable

  autotools_configure_options '--enable-gtk3ui \
    --enable-desktop-files \
    --with-flac \
    --with-mpg123'
end
