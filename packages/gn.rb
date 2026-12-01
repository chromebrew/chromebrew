require 'package'

class Gn < Package
  description 'GN is a meta-build system that generates build files for Ninja.'
  homepage 'https://gn.googlesource.com/gn/'
  version '5ba02df'
  license 'BSD'
  compatibility 'all'
  source_url 'https://gn.googlesource.com/gn'
  git_hashtag 'b2afae122eeb6ce09c52d63f67dc53fc517dbdc8'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'ce09ce176e52263514e61724eca3e7b27f064dc68a8b978cb50d5abe75408288',
     armv7l: 'ce09ce176e52263514e61724eca3e7b27f064dc68a8b978cb50d5abe75408288',
       i686: '3baaa2fe647ec0683f2df8f12233535b696018f5bbdcc212b3d3277e59cfd40a',
     x86_64: 'bb4a2e35cbc1681c607cda42412e8404a5da5ac9124eb9ca4550449dac9813d3'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'python3' => :build

  # The build process uses git describe to determine the version.
  git_clone_deep
  git_fetchtags

  def self.build
    # With the large llvm dependency and problems with -Wunused-command-line-argument, it's easier just to override the default value of clang++.
    # https://gn.issues.chromium.org/issues/42440280
    system "CXX=g++ #{'CFLAGS=-Wno-unused-value' if ARCH.eql?('armv7l')} python build/gen.py"
    system "#{CREW_NINJA} -C out"
  end

  def self.check
    system './out/gn_unittests'
  end

  def self.install
    FileUtils.install 'out/gn', "#{CREW_DEST_PREFIX}/bin/gn", mode: 0o755
  end
end
