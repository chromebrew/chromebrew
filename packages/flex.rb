require 'buildsystems/autotools'

class Flex < Autotools
  description 'Flex (The Fast Lexical Analyzer) is a fast lexical analyser generator tool for generating programs that perform pattern-matching on text.'
  homepage 'https://www.gnu.org/software/flex/'
  version '2.7.15'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/westes/flex.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '1d2461ff4fafeb5f2670ab6b7e532bd0ade76c01c8f906a960a9aeda3d1b3642',
     armv7l: '1d2461ff4fafeb5f2670ab6b7e532bd0ade76c01c8f906a960a9aeda3d1b3642',
       i686: '4e0e38f3dde14f27854d5b3e3f7c27866c95c79365b63a22c6ad443f3f6c20ec',
     x86_64: '89a568d758ba85d92a1710b7bd1c3595ea94ee8f7dbddc356c71dddd4c4e1de0'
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
