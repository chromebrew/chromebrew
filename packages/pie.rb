require 'package'

class Pie < Package
  description 'The PHP Installer for Extensions'
  homepage 'https://php.github.io/pie/'
  version '1.6.1'
  license 'BSD-3 Clause'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://github.com/php/pie/releases/download/#{version}/pie.phar"
  source_sha256 'e99400532e25cd3b65cb7b6688df93c9296a689f01bb0a4471869a3cbbac83ba'

  depends_on 'php84' unless File.exist? "#{CREW_PREFIX}/bin/php"

  no_compile_needed

  def self.install
    FileUtils.install 'pie.phar', "#{CREW_DEST_PREFIX}/bin/pie", mode: 0o755
  end
end
