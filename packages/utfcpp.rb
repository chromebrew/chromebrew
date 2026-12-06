require 'buildsystems/cmake'

class Utfcpp < CMake
  description 'UTF-8 with C++ in a Portable Way'
  homepage 'https://github.com/nemtrif/utfcpp'
  version '5.0.1'
  license 'BSL-1.0'
  compatibility 'all'
  source_url 'https://github.com/nemtrif/utfcpp.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3320a49915fbea9c663a513f065b1b1e13c83a43a332b330b45287dd7a980e27',
     armv7l: '3320a49915fbea9c663a513f065b1b1e13c83a43a332b330b45287dd7a980e27',
       i686: 'bbe792d8d43a5c3c503ad1f01a1aad76188326b2243fc5b32bd881d6da9a43ea',
     x86_64: 'cf65bf6126ac066b3fcfcdd2ff59c82174b0bc4713ef25f15902d607ded915d9'
  })
end
