require 'package'

class Pdfcrack < Package
  description 'pdfcrack is a command line, password recovery tool for PDF-files.'
  homepage 'https://sourceforge.net/projects/pdfcrack/'
  version '0.22'
  license 'GPL-2'
  compatibility 'all'
  source_url "https://sourceforge.net/projects/pdfcrack/files/pdfcrack/pdfcrack-#{version}/pdfcrack-#{version}.tar.gz"
  source_sha256 '4ecfa753181c88a5ea316d204dfc506e920a9d610db5e427fff37836395c3a67'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'd5bc520d267545f51d5a23aead63398d72d64ca168ba575804b101144c6b5e17',
     armv7l: 'd5bc520d267545f51d5a23aead63398d72d64ca168ba575804b101144c6b5e17',
       i686: 'ed046ed27edc22f20950ed8ce26deacecd331ed5c9ac7740b26bb1122a01ad1a',
     x86_64: 'b2f93f5d8e4e0cd7add5e4c02d56d1e19aca292e24d62fff6648492e580d171a'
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
