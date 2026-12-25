require 'buildsystems/autotools'

class Flex < Autotools
  description 'Flex (The Fast Lexical Analyzer) is a fast lexical analyser generator tool for generating programs that perform pattern-matching on text.'
  homepage 'https://www.gnu.org/software/flex/'
  version '2.7.26'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/westes/flex.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'dbedacf4bfc5f1494323f18d076a2a07c7dcb27ddc866b33a42d6a91ef388903',
     armv7l: 'dbedacf4bfc5f1494323f18d076a2a07c7dcb27ddc866b33a42d6a91ef388903',
       i686: '6fcb79b97c5e13ac46b8b480318bb0c7a696106ea07dd3353d7751e0b94dadf0',
     x86_64: 'f19b886aba5aa35c6353fb7da4a717e56623aee0a4fa31b89cb4a075c25b9e6f'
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
