require 'buildsystems/cmake'

class Spirv_tools < CMake
  homepage 'https://github.com/KhronosGroup/SPIRV-Tools'
  description 'API and commands for processing SPIR-V modules'
  version '2026.5'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/KhronosGroup/SPIRV-Tools.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8a8965c1753a669a01118d12bd64e4b26237bc05f215c69b93959936d4eb24a2',
     armv7l: '8a8965c1753a669a01118d12bd64e4b26237bc05f215c69b93959936d4eb24a2',
       i686: '246e50258aee3e3de39581d0955928a09d48067ec36903da8b3e27dbb3ab4588',
     x86_64: '69cc37d1de4911ae05a00354b2283d18136e967776098b875ff78bd3838ed38c'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  # depends_on 'spirv_headers' => :build

  # https://github.com/KhronosGroup/SPIRV-Tools/issues/5728
  def self.patch
    system 'utils/git-sync-deps'
  end

  # https://github.com/KhronosGroup/SPIRV-Tools/issues/3909
  cmake_options '-DSPIRV_TOOLS_BUILD_STATIC=OFF -DBUILD_SHARED_LIBS=ON'
  # 1 - spirv-tools-copyrights (Failed)
  # run_tests
end
