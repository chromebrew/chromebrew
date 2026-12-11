require 'buildsystems/autotools'

class Flex < Autotools
  description 'Flex (The Fast Lexical Analyzer) is a fast lexical analyser generator tool for generating programs that perform pattern-matching on text.'
  homepage 'https://www.gnu.org/software/flex/'
  version '2.7.19'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/westes/flex.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '6eeb0a57365fbdd3fb5aba5ab3d593697c028deb68190aaecf6644850813be58',
     armv7l: '6eeb0a57365fbdd3fb5aba5ab3d593697c028deb68190aaecf6644850813be58',
       i686: '83076126e4e21f3833e23daedca635ccc0902c6b03d5abad739f394400c7039f',
     x86_64: '32a01c796e068a632df781c030e995b7d36f29af47f6f4e6e69d679ce1ca7c24'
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
