require 'buildsystems/autotools'

class Flex < Autotools
  description 'Flex (The Fast Lexical Analyzer) is a fast lexical analyser generator tool for generating programs that perform pattern-matching on text.'
  homepage 'https://www.gnu.org/software/flex/'
  version '2.7.22'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/westes/flex.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '6a54828713ec2a690ff403f4b3214693a881223be67edd80c71cc4101bb8e675',
     armv7l: '6a54828713ec2a690ff403f4b3214693a881223be67edd80c71cc4101bb8e675',
       i686: '1190b978776435bc144a4763b0b08af6d93d2e0a6bda6aa5a9e6ee323cef4a73',
     x86_64: '33e65fac8e76cbf93300d71bf00ea7151e49108dda3494e7e8ded968c20c8e4d'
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
