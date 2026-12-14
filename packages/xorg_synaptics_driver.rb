require 'buildsystems/autotools'

class Xorg_synaptics_driver < Autotools
  description 'The Xorg Synaptics Driver package contains the X.Org Input Driver, support programs and SDK for Synaptics touchpads.'
  homepage 'https://www.x.org/wiki/'
  version '1.10.1'
  license 'MIT'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://gitlab.freedesktop.org/xorg/driver/xf86-input-synaptics.git'
  git_hashtag "xf86-input-synaptics-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '6ba198be4a6d2e113459b8200c0ae830dc626aa7c2aaf1072471f51a9f20f96b',
     armv7l: '6ba198be4a6d2e113459b8200c0ae830dc626aa7c2aaf1072471f51a9f20f96b',
     x86_64: '4ab1ef876fd37fb3de4411244a1589e436f5d3687e51e06fa9548f9ebebef2ab'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libbsd' => :executable
  depends_on 'libevdev' => :library
  depends_on 'libx11' => :executable
  depends_on 'libxau' => :executable
  depends_on 'libxcb' => :executable
  depends_on 'libxdmcp' => :executable
  depends_on 'libxext' => :executable
  depends_on 'libxfixes' => :executable
  depends_on 'libxi' => :executable
  depends_on 'libxtst' => :executable
  depends_on 'xorg_server' => :build
end
