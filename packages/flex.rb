require 'buildsystems/autotools'

class Flex < Autotools
  description 'Flex (The Fast Lexical Analyzer) is a fast lexical analyser generator tool for generating programs that perform pattern-matching on text.'
  homepage 'https://www.gnu.org/software/flex/'
  version '2.7.17'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/westes/flex.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '58dcdd48018c089a6f26256527de85602a03acacb6c6c97b938fe0729b04a1fa',
     armv7l: '58dcdd48018c089a6f26256527de85602a03acacb6c6c97b938fe0729b04a1fa',
       i686: '72e03ac0da21af27364916de9943aa5995d4a076a155167f3b54c2fb57140cc4',
     x86_64: '3eaca114633164c777d39145f94b5e273510095fcee64e06ce2aa06e6759015c'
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
