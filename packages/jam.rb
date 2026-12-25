require 'package'

class Jam < Package
  description 'Jam is a software build tool that makes building simple things simple and building complicated things manageable.'
  homepage 'https://swarm.workshop.perforce.com/projects/perforce_software-jam'
  version %w[i686 x86_64].include?(ARCH) ? '2.6.1' : '2.6'
  license 'JAM License'
  compatibility 'all'
  source_url "https://swarm.workshop.perforce.com/downloads/guest/perforce_software/jam/jam-#{version}.zip"
  source_sha256 '7c510be24dc9d0912886c4364dc17a013e042408386f6b937e30bd9928d5223c'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'f3b20e59eef2b8445d75ef628daadca9b42a2cb337c0ad19e83065f16f4e08fa',
     armv7l: 'f3b20e59eef2b8445d75ef628daadca9b42a2cb337c0ad19e83065f16f4e08fa',
       i686: '21bbc94c01a72372a3aa91861b5336926b487da009ad64a2dbcf3c0ff3d081fb',
     x86_64: '92486326835c1736b01513feebb9f9dcf17e4cd58ae1722a3bfb5ee2e17d8cfe'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'unzip' => :build

  def self.patch
    # Side note here. I never would have been able to solve these errors quickly without AI assistance.
    # Since the project maintainer is not opening up a public repo, he doesn't get any upstream patches.
    system "sed -i 's,jam0,jam,g' Makefile"
    # Fix error: implicit declaration of function ‘vfork’ [-Wimplicit-function-declaration].
    system "sed -i '46i# include <unistd.h>' execunix.c"
    # Fix error: implicit declaration of function ‘wait’ [-Wimplicit-function-declaration].
    system "sed -i '47i# include <sys/wait.h>' execunix.c"
    # Fix error: implicit declaration of function ‘read’; did you mean ‘fread’? [-Wimplicit-function-declaration].
    system "sed -i '40i# include <unistd.h>' fileunix.c"
    # Fix error: return type defaults to ‘int’ [-Wimplicit-int].
    system "sed -i 's,^main(,int main(,' jam.c"
    # Fix error: implicit declaration of function ‘unlink’ [-Wimplicit-function-declaration].
    system "sed -i '64i# include <unistd.h>' make1.c"
    # Fix error: implicit declaration of function ‘yylineno’; did you mean ‘yylineo’? [-Wimplicit-function-declaration].
    system "sed -i '80i        int             yylineno,' parse.c"
    system "sed -i 's,yylineno();,yylineno;,' parse.c"
    # Fix error: conflicting types for ‘parse_make’.
    FileUtils.cp 'parse.h', 'parser.h'
    system "sed -i '40,48d' parser.h"
    system "sed -i 's,parse.h,parser.h,' parse.c"
  end

  def self.build
    system 'make'
  end

  def self.install
    FileUtils.install 'jam', "#{CREW_DEST_PREFIX}/bin/jam", mode: 0o755
  end
end
