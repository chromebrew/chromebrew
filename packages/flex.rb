require 'buildsystems/autotools'

class Flex < Autotools
  description 'Flex (The Fast Lexical Analyzer) is a fast lexical analyser generator tool for generating programs that perform pattern-matching on text.'
  homepage 'https://www.gnu.org/software/flex/'
  version '2.7.23'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/westes/flex.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '2f7e924eb8273a420895964c560c40e29a870f106843337a12afec11e33f7fcb',
     armv7l: '2f7e924eb8273a420895964c560c40e29a870f106843337a12afec11e33f7fcb',
       i686: '5fe90e7532e5619da5cd5c39fd4a1c727e5e33081e2c086e8f77e923ff9d947d',
     x86_64: 'df5ed55917a816993557c75ccde14adcd51ea5238762ae304872c81a64bbbb6f'
  })

  depends_on 'bison' => :build
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'm4' => :build

  autotools_configure_options '--with-pic --disable-static --enable-shared'

  autotools_install_extras do
    FileUtils.ln_s "#{CREW_PREFIX}/bin/flex", "#{CREW_DEST_PREFIX}/bin/lex"
  end
end
