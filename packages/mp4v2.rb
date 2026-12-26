require 'buildsystems/autotools'

class Mp4v2 < Autotools
  description 'MP4v2 Library: This library provides functions to read, create, and modify mp4 files'
  homepage 'https://code.google.com/archive/p/mp4v2/'
  version '2.1.4'
  license 'MPL-1.1'
  compatibility 'all'
  source_url 'https://github.com/enzo1982/mp4v2.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8d21bc9b51b9c4dca511730da641241ace90e9913c8e0d49968ead6ad8880158',
     armv7l: '8d21bc9b51b9c4dca511730da641241ace90e9913c8e0d49968ead6ad8880158',
       i686: '0acffd2d9911346d89c4fe37143656a2d0633ca0fde14118270a008e295eadaa',
     x86_64: '43bcb0e9a41c372073e17a11b08279852c9caf87c5196543dd145bb61823a637'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library

  autotools_configure_options '--disable-debug'
end
