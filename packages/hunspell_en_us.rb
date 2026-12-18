require 'package'

class Hunspell_en_us < Package
  description 'Hunspell US English dictionary'
  homepage 'http://hunspell.github.io/'
  version '26.8.4.1'
  license 'MPL-1.1, GPL-2 and LGPL-2.1'
  compatibility 'all'
  source_url 'https://github.com/LibreOffice/dictionaries.git'
  git_hashtag "libreoffice-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '573d5f2760ad4408fa64d88e43e0980a7c3b65346c4c9f0bb00ad0d9a803b102',
     armv7l: '573d5f2760ad4408fa64d88e43e0980a7c3b65346c4c9f0bb00ad0d9a803b102',
       i686: '178b50d93a3b4822e7e582ab9b088da2d914f0430efb67faf1f77b23471461d8',
     x86_64: '28470f417962f4401bd94bd66c9f5243a97fe495bf23dfe6a24d0916df7b77c0'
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
