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
    aarch64: 'a095258812bf71bf8797008cafec07da41bd2fd987e53cf3f94de1c93c7a3fa0',
     armv7l: 'a095258812bf71bf8797008cafec07da41bd2fd987e53cf3f94de1c93c7a3fa0',
       i686: 'a090d719e7c4b8a921eb5450bd8ac21e046ae6e21037082cd7f48c6b3612732c',
     x86_64: '48428d9f38db3923a7612d713257e74db050719b749107004b6e75e2dd46339c'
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
