require 'package'

class Nedit < Package
  description 'A fast, compact Motif/X11 plain text editor, for most popular Unix systems.'
  homepage 'https://sourceforge.net/projects/nedit/'
  version '5.8.1'
  license 'GPL-2'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://downloads.sourceforge.net/project/nedit/nedit-source/nedit-#{version}-src.tar.gz"
  source_sha256 '17d4e3833c7066bea6be3ace5b1563d799a9eb48d8630c46d8bcefbaed49d74f'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '21d9fa9fb3353638c46373fc4153eb4738a4362b5dc02ea9bca231615ad430ee',
     armv7l: '21d9fa9fb3353638c46373fc4153eb4738a4362b5dc02ea9bca231615ad430ee',
     x86_64: '2647d0c98b5b21227f7c1b03f7dd5d334d27548070867324170d8db63aa21eb1'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'libx11' => :executable
  depends_on 'libxt' => :executable
  depends_on 'motif' => :executable

  def self.patch
    system "sed -i 's/\$@/linux/g' Makefile"
  end

  def self.build
    system 'make', 'linux'
    Dir.chdir 'doc' do
      system 'make', 'man'
    end
  end

  def self.check
    system 'make', 'check'
  end

  def self.install
    FileUtils.install 'source/nc', "#{CREW_DEST_PREFIX}/bin/nc", mode: 0o755
    FileUtils.install 'source/nedit', "#{CREW_DEST_PREFIX}/bin/nedit", mode: 0o755
    FileUtils.install 'doc/nc.man', "#{CREW_DEST_MAN_PREFIX}/man1/nc.1", mode: 0o644
    FileUtils.install 'doc/nedit.man', "#{CREW_DEST_MAN_PREFIX}/man1/nedit.1", mode: 0o644
  end
end
