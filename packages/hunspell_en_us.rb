require 'package'

class Hunspell_en_us < Package
  description 'Hunspell US English dictionary'
  homepage 'http://hunspell.github.io/'
  version '27.2.0.1'
  license 'MPL-1.1, GPL-2 and LGPL-2.1'
  compatibility 'all'
  source_url 'https://github.com/LibreOffice/dictionaries.git'
  git_hashtag "libreoffice-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7debadaad89f796848a680a4c57d3b4c47b55ec34e321e3a0a8a9cd2ae4d03e8',
     armv7l: '7debadaad89f796848a680a4c57d3b4c47b55ec34e321e3a0a8a9cd2ae4d03e8',
       i686: '69650051e6cfad683126fc6689c81d9751416759c4291ba9cc5a1754c099586b',
     x86_64: '6fe671063097ccaee4f8c784a0d7b910c5950056012989417ab9adff9a96af01'
  })

  depends_on 'hunspell_base'

  def self.install
    FileUtils.install 'en/en_US.aff', "#{CREW_DEST_HOME}/Library/Spelling/en_US.aff", mode: 0o644
    FileUtils.install 'en/en_US.dic', "#{CREW_DEST_HOME}/Library/Spelling/en_US.dic", mode: 0o644

    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/etc/env.d/"
    File.write "#{CREW_DEST_PREFIX}/etc/env.d/hunspell_en_us", <<~EOF
      # American English hunspell configuration
      export DICTIONARY=en_US
    EOF
  end
end
