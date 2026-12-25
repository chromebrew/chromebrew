require 'buildsystems/cmake'

class Libvpl < CMake
  description 'Intel® Video Processing Library (Intel® VPL) API, dispatcher, and examples'
  homepage 'https://intel.github.io/libvpl/'
  version '2.18.0'
  license 'MIT'
  compatibility 'x86_64'
  source_url 'https://github.com/intel/libvpl.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
     x86_64: '4d8a0cdd86a58f37b5708d813649568166e7cbc13d2d4f48bb76fd7c9d6295d8'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libdrm' => :library
  depends_on 'libva' => :library
  depends_on 'libx11' => :library
  depends_on 'libxcb' => :library
  depends_on 'wayland' => :library
  depends_on 'wayland_protocols' => :build

  cmake_options '-DBUILD_TESTS=OFF -DINSTALL_EXAMPLE_CODE=OFF'
end
