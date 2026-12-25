require 'package'

class Pdfcrack < Package
  description 'pdfcrack is a command line, password recovery tool for PDF-files.'
  homepage 'https://sourceforge.net/projects/pdfcrack/'
  version '0.23'
  license 'GPL-2'
  compatibility 'all'
  source_url "https://sourceforge.net/projects/pdfcrack/files/pdfcrack/pdfcrack-#{version}/pdfcrack-#{version}.tar.gz"
  source_sha256 '7fa9e363ebd0cff468cb1b3f85008bfed0b56cc6b14b033a42b131e2b32022c3'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '51cf40112b02ef97417abdb19b3234b12e994714ec85200f2bba0eaac81f6ac3',
     armv7l: '51cf40112b02ef97417abdb19b3234b12e994714ec85200f2bba0eaac81f6ac3',
       i686: 'f011d5790f44b1e1148a3b6b4f4ab6bf5d012840f5184b843acef264b68f3122',
     x86_64: 'fa7bf7d1f42af74f8a9c1e977a3a29e1de7c8b209d8b86f8b8fbfa2841d150cb'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  def self.build
    system 'make'
  end

  def self.install
    FileUtils.install 'pdfcrack', "#{CREW_DEST_PREFIX}/bin/pdfcrack", mode: 0o755
    FileUtils.install 'pdfcrack.1', "#{CREW_DEST_MAN_PREFIX}/man1/pdfcrack.1", mode: 0o644
  end
end
