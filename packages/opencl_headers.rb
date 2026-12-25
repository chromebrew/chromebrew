require 'buildsystems/cmake'

class Opencl_headers < CMake
  description 'OpenCL header files'
  homepage 'https://github.com/KhronosGroup/OpenCL-Headers'
  version '2026.12.21'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/KhronosGroup/OpenCL-Headers.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '506582ec300058c0987dfeaed75b1b82d8b06e15bcb5bc009306e574fc8ed22f',
     armv7l: '506582ec300058c0987dfeaed75b1b82d8b06e15bcb5bc009306e574fc8ed22f',
       i686: 'a1dfd562b4db3f48d39cd76a4822b0405dd350c8fa52ff8fc29f78dabcc862ee',
     x86_64: '64dccbc689f5a342a68c62e81f5c7d08e91abdf705669e6cc64019b61855c119'
  })
end
