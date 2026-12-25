require 'buildsystems/cmake'

class Mimalloc < CMake
  description 'General-purpose allocator with excellent performance characteristics'
  homepage 'https://github.com/microsoft/mimalloc'
  version '3.7.3'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/microsoft/mimalloc.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '19a353dd8a25218cf3c430549b362abe64e9cfa9e18a8ddcf196a23ae9f00128',
     armv7l: '19a353dd8a25218cf3c430549b362abe64e9cfa9e18a8ddcf196a23ae9f00128',
       i686: 'd2f0be09ed8321ecdf8a51e7e92b3e439c1cc1268b5f5118b55557024f62485b',
     x86_64: 'a6c4537d94d6f2fb45118371085f0bc6b26fa6598c1bc03057997e62f9ec3057'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library

  cmake_options '-DMI_BUILD_TESTS=OFF'
end
