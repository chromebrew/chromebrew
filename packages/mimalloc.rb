require 'buildsystems/cmake'

class Mimalloc < CMake
  description 'General-purpose allocator with excellent performance characteristics'
  homepage 'https://github.com/microsoft/mimalloc'
  version '3.7.2'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/microsoft/mimalloc.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '44a8d16331af08a85dc693866164f78cd71aaaf8301341e58fd575e0b4f77392',
     armv7l: '44a8d16331af08a85dc693866164f78cd71aaaf8301341e58fd575e0b4f77392',
       i686: '6c8fbde1ceb2c10aa14168a74a646bb8b389dc1ca5f7191a58a72bbc965efff6',
     x86_64: 'f54eaf48e21c56dfabf5aa69533b40b6ca35bc8230ecf56e11bbfd0a1155fc24'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library

  cmake_options '-DMI_BUILD_TESTS=OFF'
end
