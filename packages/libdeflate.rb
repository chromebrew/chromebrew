require 'buildsystems/cmake'

class Libdeflate < CMake
  description 'Heavily optimized library for DEFLATE compression and decompression'
  homepage 'https://github.com/ebiggers/libdeflate/'
  version '1.27'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/ebiggers/libdeflate.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'ad58d4ea97433bed9b7cd53f75809bb77bb0a710d8da6fe9850b6071f279d513',
     armv7l: 'ad58d4ea97433bed9b7cd53f75809bb77bb0a710d8da6fe9850b6071f279d513',
       i686: 'ad79f3c57ca32944967fa675759b3bc0d7f2270d150967d4dd0e26595993ce61',
     x86_64: 'd1aa3cd4aefda31419d80bb8a5b1afd139bcf12b67762941ce2fef9ce0c9582b'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
end
