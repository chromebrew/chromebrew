# The c11threads threads.h breaks builds on software that uses gnulib.
# See: https://github.com/jtsiomb/c11threads/issues/19
# Note that c11threads is a workaround for C11 Threads only being
# introduced in Glibc 2.28 as per:
# https://sourceware.org/bugzilla/show_bug.cgi?id=14092#c10
require 'package'

class C11threads < Package
  description 'Trivial C11 threads.h implementation over POSIX threads'
  homepage 'https://github.com/jtsiomb/c11threads'
  version '2.0'
  max_glibc '2.30'
  license 'public-domain'
  compatibility 'all'
  source_url 'https://github.com/jtsiomb/c11threads.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '93d6d65b51eb3f7dc853f1405dcf6196409fc70698596f535b8187a10a572d1b',
     armv7l: '93d6d65b51eb3f7dc853f1405dcf6196409fc70698596f535b8187a10a572d1b',
       i686: 'cf894fbde234352b98b1791ad13459427ec6c5ea552fb602d81193cfc0dc92aa',
     x86_64: '357af27ddebdf1566d0bb64e59a2c60d507b13ab32919dc8c7f4281fcc2c904a'
  })

  def self.install
    # Fix error: weak declaration of 'thrd_exit' must be public.
    system "sed -i 's,static C11THREADS_INLINE void thrd_exit,public C11THREADS_INLINE void thrd_exit,' c11threads.h"
    FileUtils.install 'c11threads.h', "#{CREW_DEST_PREFIX}/include/threads.h", mode: 0o644
  end
end
