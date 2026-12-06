require 'buildsystems/autotools'

class Flex < Autotools
  description 'Flex (The Fast Lexical Analyzer) is a fast lexical analyser generator tool for generating programs that perform pattern-matching on text.'
  homepage 'https://www.gnu.org/software/flex/'
  version '2.7.16'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/westes/flex.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'affb9eaf66688d5195fdaf118bd96d6449503a1173c3d19c806b4354e28aa339',
     armv7l: 'affb9eaf66688d5195fdaf118bd96d6449503a1173c3d19c806b4354e28aa339',
       i686: '3c4c790dd59d55abe6067c43fc52b38ad92b48045deab3a8be3cdcbf55ca8efd',
     x86_64: 'a2e9275c09dfe23972e0190213822ca7c0e65f35babcb5d3012d05cbe6ffaca6'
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
