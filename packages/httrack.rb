require 'buildsystems/autotools'

class Httrack < Autotools
  description 'HTTrack is a free (GPL, libre/free software) and easy-to-use offline browser utility. It allows you to download a World Wide Web site from the Internet to a local directory, building recursively all directories, getting HTML, images, and other files from the server to your computer.'
  homepage 'http://www.httrack.com/'
  version '3.52.0'
  license 'GPL-3'
  compatibility 'all'
  source_url "https://github.com/xroche/httrack/releases/download/#{version}/httrack-#{version}.tar.gz"
  source_sha256 'b88b280c56de520ff0dc4edee2c678bc1ad3a7fd8538021754d78b9469ccb6c2'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5dd15effdf867feaeea1798f911cdbde7f2cc521ac89671acc612941b0b5bbb3',
     armv7l: '5dd15effdf867feaeea1798f911cdbde7f2cc521ac89671acc612941b0b5bbb3',
       i686: '02ba72f86cc533c5c024fef9b38a227f17c68db914499b017100defb80833cf9',
     x86_64: '9626f68b15b77b0dc8a31be530e841661fa6e7822e41b645f1c57ba33e0b85fc'
  })

  depends_on 'brotli' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'openssl' => :library
  depends_on 'zlib' => :library
  depends_on 'zstd' => :library

  autotools_skip_autoreconf
  autotools_skip_bootstrap
end
