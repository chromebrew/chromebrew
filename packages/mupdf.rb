require 'package'

class Mupdf < Package
  description 'MuPDF is a lightweight open source software framework for viewing and converting PDF, XPS, and E-book documents.'
  homepage 'https://mupdf.com/'
  version '1.28.7'
  license 'GPL-3'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/ArtifexSoftware/mupdf.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '0ff2e89fd1307e2e64616c2571376315c4c061f0d427fb155920e1a6b5e06cb8',
     armv7l: '0ff2e89fd1307e2e64616c2571376315c4c061f0d427fb155920e1a6b5e06cb8',
     x86_64: 'cb2a78e3389bb27d182795c5949bcf41bf52910bdf7c3049bc690b5a3c616abb'
  })

  depends_on 'freeglut'
  depends_on 'freetype'
  depends_on 'gcc_lib' # R
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'jbigkit'
  depends_on 'libglvnd' => :executable
  depends_on 'libjpeg_turbo'
  depends_on 'libx11' => :executable
  depends_on 'libxext' => :executable
  depends_on 'libxrandr' => :executable
  depends_on 'openjpeg'
  depends_on 'openssl' => :executable
  depends_on 'sommelier' => :logical unless ARCH == 'i686'

  def self.build
    if ARCH == 'i686'
      system "make HAVE_X11=no prefix=#{CREW_PREFIX}"
    else
      system "make prefix=#{CREW_PREFIX}"
    end
  end

  def self.install
    system 'make', "DESTDIR=#{CREW_DEST_DIR}", 'install'
  end

  def self.postinstall
    ExitMessage.add "\nType 'mupdf-gl' to get started.\n"
  end
end
