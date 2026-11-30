require 'package'

class Sbcl < Package
  description 'Steel Bank Common Lisp (SBCL) is a high performance Common Lisp compiler.'
  homepage 'http://www.sbcl.org/index.html'
  version '2.6.11'
  license 'MIT'
  compatibility 'all'
  source_url "https://downloads.sourceforge.net/project/sbcl/sbcl/#{version}/sbcl-#{version}-source.tar.bz2"
  source_sha256 '198009fd584aa45e4a580d3f73957d50f549c4e9d98f51b08709d407ebbe634f'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '786c3ee31cc9d60e34b9e3370e1ba9fc5e3c3ccfebd168111ddc21acc229acce',
     armv7l: '786c3ee31cc9d60e34b9e3370e1ba9fc5e3c3ccfebd168111ddc21acc229acce',
       i686: '4fbb45f27258d102880489c476012ad9d7dd41d38a1d234de91871d28212249d',
     x86_64: 'e92e6a111b6dff986d3bde9f628007ba6c21adea4ab7e1024c2a18e9274765fe'
  })

  depends_on 'clisp' => :build
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  def self.build
    system "sh ./make.sh --prefix=#{CREW_PREFIX} --xc-host='clisp'"
  end

  def self.install
    system "INSTALL_ROOT=#{CREW_DEST_PREFIX} sh install.sh"
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/share/sbcl"
    FileUtils.mv "#{CREW_DEST_PREFIX}/bin", "#{CREW_DEST_PREFIX}/share/sbcl"
    FileUtils.mv "#{CREW_DEST_PREFIX}/lib", "#{CREW_DEST_PREFIX}/share/sbcl"
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/bin"
    FileUtils.ln_s "#{CREW_PREFIX}/share/sbcl/bin/sbcl", "#{CREW_DEST_PREFIX}/bin/sbcl"
  end
end
