require 'package'

class Pkg_7_zip < Package
  description 'Official implantation of 7za.exe in Linux. File archiver with a high compression ratio.'
  homepage 'https://www.7-zip.org'
  license 'LGPL-2.1+'
  version '26.07'
  compatibility 'all'
  source_url({
    aarch64: "https://github.com/ip7z/7zip/releases/download/#{version}/7z#{version.delete('.')}-linux-arm.tar.xz",
     armv7l: "https://github.com/ip7z/7zip/releases/download/#{version}/7z#{version.delete('.')}-linux-arm.tar.xz",
       i686: "https://github.com/ip7z/7zip/releases/download/#{version}/7z#{version.delete('.')}-linux-x86.tar.xz",
     x86_64: "https://github.com/ip7z/7zip/releases/download/#{version}/7z#{version.delete('.')}-linux-x64.tar.xz"
  })
  source_sha256({
    aarch64: 'a40b162395bcbf1199e6cb96a9dd4758a9f29e5569b8b188fe0b32887fadbd21',
     armv7l: 'a40b162395bcbf1199e6cb96a9dd4758a9f29e5569b8b188fe0b32887fadbd21',
       i686: '7da8cc9918df03d19a4319e818d5cd80df14ad870af6e9a83c7bf5906fdf1d92',
     x86_64: '727abe35ce156da6eb45c369467e2d10ca22939b647fe5c011745d9556a55615'
  })

  no_compile_needed

  def self.install
    FileUtils.install '7zz', "#{CREW_DEST_PREFIX}/bin/7zz", mode: 0o755
    FileUtils.install '7zzs', "#{CREW_DEST_PREFIX}/bin/7zzs", mode: 0o755
    FileUtils.ln_s "#{CREW_PREFIX}/bin/7zz", "#{CREW_DEST_PREFIX}/bin/7z"
    FileUtils.ln_s "#{CREW_PREFIX}/bin/7zz", "#{CREW_DEST_PREFIX}/bin/7za"
    FileUtils.ln_s "#{CREW_PREFIX}/bin/7zz", "#{CREW_DEST_PREFIX}/bin/7zr"
  end
end
