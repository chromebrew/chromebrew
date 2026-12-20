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
    aarch64: 'a9f9adb257021bc7684e222f1db2aa1ed94705b61a67e8a506ee4f9cb63deda5',
     armv7l: 'a9f9adb257021bc7684e222f1db2aa1ed94705b61a67e8a506ee4f9cb63deda5',
       i686: '4914a5a4a5d544051243638ab5e1f27f4b0e67984abbac654b800d35b58f7109',
     x86_64: 'bbbd69e4787b4b20b3c3252b12084dedd75431a6d7bdeca2f84d010d788ca3cd'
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
