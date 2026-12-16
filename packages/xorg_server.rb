require 'buildsystems/meson'

class Xorg_server < Meson
  description 'The Xorg Server is the core of the X Window system.'
  homepage 'https://gitlab.freedesktop.org/xorg/xserver'
  version '26.1.0'
  license 'BSD-3, MIT, BSD-4, MIT-with-advertising, ISC and custom'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://gitlab.freedesktop.org/xorg/xserver.git'
  git_hashtag "xorg-server-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b09fd4b9be972a187cf06886d94c8511eb012acaa13e21b19262a14ba923482e',
     armv7l: 'b09fd4b9be972a187cf06886d94c8511eb012acaa13e21b19262a14ba923482e',
     x86_64: 'abe1adcbd7f728bf7fbcb7ae072ce48a0d92812f4992f2897691cccb207a677b'
  })

  depends_on 'dbus' => :executable
  depends_on 'eudev' => :library
  depends_on 'font_util' => :build
  depends_on 'gcc_lib' => :build
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'graphite' => :build
  depends_on 'libbsd' => :library
  depends_on 'libdrm' => :library
  depends_on 'libepoxy' => :library
  depends_on 'libfontenc' => :build
  depends_on 'libglvnd' => :library
  depends_on 'libinput' => :build
  depends_on 'libmd' => :executable
  depends_on 'libpciaccess' => :executable
  depends_on 'libtirpc' => :executable
  depends_on 'libunwind' => :build
  depends_on 'libx11' => :executable
  depends_on 'libxau' => :executable
  depends_on 'libxcb' => :executable
  depends_on 'libxcvt' => :executable
  depends_on 'libxdmcp' => :library
  depends_on 'libxext' => :executable
  depends_on 'libxfont2' => :library
  depends_on 'libxkbcommon' => :build
  depends_on 'libxkbfile' => :library
  depends_on 'libxshmfence' => :executable
  depends_on 'libxtrans' => :build
  depends_on 'lzma' => :build
  depends_on 'mesa' => :library
  depends_on 'pixman' => :library
  depends_on 'xcb_util' => :executable
  depends_on 'xcb_util_cursor' => :build
  depends_on 'xcb_util_image' => :executable
  depends_on 'xcb_util_keysyms' => :executable
  depends_on 'xcb_util_renderutil' => :executable
  depends_on 'xcb_util_wm' => :executable
  depends_on 'xcb_util_xrm' => :build
  depends_on 'xkbcomp' => :build
  depends_on 'xorg_proto' => :build

  meson_options "-Db_asneeded=false \
              -Dipv6=true \
              -Dxvfb=true \
              -Dxnest=true \
              -Dxcsecurity=true \
              -Dxorg=true \
              -Dxephyr=true \
              -Dglamor=true \
              -Dudev=true \
              -Dxwin=false \
              -Dsystemd_logind=false \
              -Dint10=auto \
              -Dlog_dir=#{CREW_PREFIX}/var/log"

  meson_install_extras do
    # Get these from xwayland package
    @deletefiles = %W[#{CREW_DEST_PREFIX}/bin/Xwayland #{CREW_DEST_LIB_PREFIX}/xorg/protocol.txt]
    @deletefiles.each do |f|
      FileUtils.rm_f f
    end
  end
end
