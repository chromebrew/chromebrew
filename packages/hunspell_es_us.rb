require 'package'

class Hunspell_es_us < Package
  description 'Diccionarios de español de Hunspell'
  homepage 'http://hunspell.github.io/'
  version '27.2.0.1'
  license 'MPL-1.1, GPL-2 and LGPL-2.1'
  compatibility 'all'
  source_url 'https://github.com/LibreOffice/dictionaries.git'
  git_hashtag "libreoffice-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'd7e1466e35c22201e2e8886ec4ead8978a63b883a1958b01cefb7212e7819736',
     armv7l: 'd7e1466e35c22201e2e8886ec4ead8978a63b883a1958b01cefb7212e7819736',
       i686: '3f0b4bb738bbe39901881b5c540f8b6a878cdc509c8bdac9ed452f06fc1f91dd',
     x86_64: '84fc10afecc36b55c264ef722c9e3c5193e76eba3a7e32a7182aeb8095b0aa7f'
  })

  depends_on 'hunspell_base'

  def self.install
    FileUtils.install 'es/es_US.aff', "#{CREW_DEST_HOME}/Library/Spelling/es_US.aff", mode: 0o644
    FileUtils.install 'es/es_US.dic', "#{CREW_DEST_HOME}/Library/Spelling/es_US.dic", mode: 0o644

    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/etc/env.d/"
    File.write "#{CREW_DEST_PREFIX}/etc/env.d/hunspell_es_us", <<~EOF
      # Configuración de hunspell
      export DICTIONARY=es_US
    EOF
  end
end
