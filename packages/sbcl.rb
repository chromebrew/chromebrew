require 'package'

class Sbcl < Package
  description 'Steel Bank Common Lisp (SBCL) is a high performance Common Lisp compiler.'
  homepage 'http://www.sbcl.org/index.html'
  version '2.7.0'
  license 'MIT'
  compatibility 'all'
  source_url "https://downloads.sourceforge.net/project/sbcl/sbcl/#{version}/sbcl-#{version}-source.tar.bz2"
  source_sha256 'e53a19dae911fd4071368b68701766cda4891c013fcbc1cc6ae0e72bc75a0d88'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '07b26fb3f6e3ab884ae18cc7b3da1d1275bca6326624cafaeb3423da93dc5899',
     armv7l: '07b26fb3f6e3ab884ae18cc7b3da1d1275bca6326624cafaeb3423da93dc5899',
       i686: '4072b74ea6dcc4f3dae8b793ea2a47399f8356716e6104527c4990cd2c7cb73c',
     x86_64: 'aaf5c00057bcd97e8908cd044ce5225cddfda90b61639a5ec72cdc759b275ab6'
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
