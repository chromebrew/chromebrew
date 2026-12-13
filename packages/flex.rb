require 'buildsystems/autotools'

class Flex < Autotools
  description 'Flex (The Fast Lexical Analyzer) is a fast lexical analyser generator tool for generating programs that perform pattern-matching on text.'
  homepage 'https://www.gnu.org/software/flex/'
  version '2.7.20'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/westes/flex.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '1de954e79abeed3501d079d3ed8420f157f7bb05d9342ad7b5ef1ef3046f98ad',
     armv7l: '1de954e79abeed3501d079d3ed8420f157f7bb05d9342ad7b5ef1ef3046f98ad',
       i686: '682f33a0a4d7c4bdf198cd1613809e7d80f447f0d6899b537446a69b73a16c60',
     x86_64: 'e317a0c4cb81b9741660ece90f3c68f7e3fcee4b441122b292cfb1c2ac09f83f'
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
