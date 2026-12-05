require 'buildsystems/cmake'

class Spirv_llvm_translator < CMake
  description 'Tool and a library for bi-directional translation between SPIR-V and LLVM IR'
  homepage 'https://github.com/KhronosGroup/SPIRV-LLVM-Translator'
  version '23.1.4'
  license 'Apache-2.0 WITH LLVM-exception'
  compatibility 'all'
  source_url 'https://github.com/KhronosGroup/SPIRV-LLVM-Translator.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'ba22323cad1b372150103bd3a904c6c04bfdfa3ce12b0f89c1f71bbb36426a8a',
     armv7l: 'ba22323cad1b372150103bd3a904c6c04bfdfa3ce12b0f89c1f71bbb36426a8a',
       i686: 'ec66cb4ef3683036e2a5a1663c6830faefc3a35b4680c8bb97892b5a49a95145',
     x86_64: 'e84d4f2c310692fff3d1f4c6daa6dc0c1c3d0e9c86551cc925afb1fe43b4103a'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'llvm_dev' => :build
  depends_on 'llvm_lib' => :library
  depends_on 'spirv_tools' => :build

  cmake_options '-DBUILD_SHARED_LIBS=ON'
end
