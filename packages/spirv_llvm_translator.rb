require 'buildsystems/cmake'

class Spirv_llvm_translator < CMake
  description 'Tool and a library for bi-directional translation between SPIR-V and LLVM IR'
  homepage 'https://github.com/KhronosGroup/SPIRV-LLVM-Translator'
  version '23.1.5'
  license 'Apache-2.0 WITH LLVM-exception'
  compatibility 'all'
  source_url 'https://github.com/KhronosGroup/SPIRV-LLVM-Translator.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3bd6672c245298e7421cb91c315b55551c5c19d8eed07507ceddced657c1f243',
     armv7l: '3bd6672c245298e7421cb91c315b55551c5c19d8eed07507ceddced657c1f243',
       i686: 'eaac8a1c3f3bbe1dc416959b76ca3e8af909e3385c0860d2509ce80a4387a133',
     x86_64: 'e036a842f944b897bb57de6f676a6ced71d4e68785dbe3f964d0f1bdf2a1b270'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'llvm_dev' => :build
  depends_on 'llvm_lib' => :library
  depends_on 'spirv_tools' => :build

  cmake_options '-DBUILD_SHARED_LIBS=ON'
end
