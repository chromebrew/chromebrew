require 'buildsystems/cmake'

class Avisynthplus < CMake
  description 'An improved version of the AviSynth frameserver'
  homepage 'https://avs-plus.net/'
  version '3.7.6'
  license 'GPL-2 and GPL-2-with-linking-exception'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/AviSynth/AviSynthPlus.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'd4f90c0788de2873f2ac72de89bcbe86f71e834aff619665a6253ce32b80cb58',
     armv7l: 'd4f90c0788de2873f2ac72de89bcbe86f71e834aff619665a6253ce32b80cb58',
     x86_64: '1b72d06881b36af79f42c84443a67af9ceeb6768f75f15ddc27f55011374aed5'
  })

  depends_on 'devil' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'soundtouch' => :library

  git_fetchtags

  # Fix error: inlining failed in call to ‘always_inline’.
  cmake_options "-DCMAKE_CXX_FLAGS=' -march=native'"
end
