require 'package'

class Pie < Package
  description 'The PHP Installer for Extensions'
  homepage 'https://php.github.io/pie/'
  version '1.6.4'
  license 'BSD-3 Clause'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://github.com/php/pie/releases/download/#{version}/pie.phar"
  source_sha256 '16e87b4e3870dc3045690afaf0b6833dab4af23b418cebd121aedb96ffe1946d'

  depends_on 'php84' unless File.exist? "#{CREW_PREFIX}/bin/php"

  no_compile_needed

  def self.install
    FileUtils.install 'pie.phar', "#{CREW_DEST_PREFIX}/bin/pie", mode: 0o755
  end
end
