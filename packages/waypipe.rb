require 'buildsystems/meson'

class Waypipe < Meson
  description 'A proxy for Wayland protocol applications.'
  homepage 'https://gitlab.freedesktop.org/mstoeckl/waypipe'
  version '0.11.4'
  license 'MIT'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://gitlab.freedesktop.org/mstoeckl/waypipe.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e300eb285bfad61abe8f87f168300e93ce68d1fa48c0029857a8cbed99a402d0',
     armv7l: 'e300eb285bfad61abe8f87f168300e93ce68d1fa48c0029857a8cbed99a402d0',
     x86_64: '7e0e19af6e4285e2f88b6ee96b2e309a0acc33e9568dcb053d37d177e22505aa'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'libdrm' => :build
  depends_on 'rust' => :build
  depends_on 'scdoc' => :build
  depends_on 'shaderc' => :build
  depends_on 'speexdsp' => :build

  def self.prebuild
    system 'cargo fetch --locked'
  end

  meson_options '-Dwith_systemtap=false'
end
