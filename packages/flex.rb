require 'buildsystems/autotools'

class Flex < Autotools
  description 'Flex (The Fast Lexical Analyzer) is a fast lexical analyser generator tool for generating programs that perform pattern-matching on text.'
  homepage 'https://www.gnu.org/software/flex/'
  version '2.7.14'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/westes/flex.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e84f8e12d3012ef14cfe21cd95a56bd425767f288bf44778f5bc6ebcc31194ca',
     armv7l: 'e84f8e12d3012ef14cfe21cd95a56bd425767f288bf44778f5bc6ebcc31194ca',
       i686: 'dac0cadcf34ecd7a183fbb019a6db449b586a566ced028f50ec277fe7763db26',
     x86_64: 'ee9af05eb7df41239a95a2942216e01ea8c85576a8a5896b2fb340e5c7ad734f'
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
