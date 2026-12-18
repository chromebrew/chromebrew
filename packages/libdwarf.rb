require 'buildsystems/cmake'

class Libdwarf < CMake
  description 'Contains source for libdwarf, a library for reading DWARF2 and later DWARF.'
  homepage 'https://github.com/davea42/libdwarf-code'
  version '2.3.4'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://github.com/davea42/libdwarf-code.git'
  git_hashtag "libdwarf-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8cefbcd4688abde2b643a8732705ec26291e427d44ce328913c48ff8b5bb164d',
     armv7l: '8cefbcd4688abde2b643a8732705ec26291e427d44ce328913c48ff8b5bb164d',
       i686: '28a4664b6a3569951d4b135c1156df30441c625efa958c115bfbd77a1f356db9',
     x86_64: 'bb020550eb041058c834913758cdf92f4082e7b895d812c91de1f83cb05466cf'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'zlib' => :library
  depends_on 'zstd' => :library

  cmake_install_extras do
    # Remove conflict with elfutils.
    FileUtils.rm_f "#{CREW_DEST_PREFIX}/include/dwarf.h"
  end
end
