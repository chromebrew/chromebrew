require 'buildsystems/autotools'

class Flex < Autotools
  description 'Flex (The Fast Lexical Analyzer) is a fast lexical analyser generator tool for generating programs that perform pattern-matching on text.'
  homepage 'https://www.gnu.org/software/flex/'
  version '2.7.25'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/westes/flex.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '4244f6db2173ea52feb3c06caf3b0f57233f9a43423369ab5a35d14fcbd88d5f',
     armv7l: '4244f6db2173ea52feb3c06caf3b0f57233f9a43423369ab5a35d14fcbd88d5f',
       i686: 'fab7861ce06c7524ad297d61497dcfd26eae6bd54ffb68f278265a572d9ef851',
     x86_64: '42d4a3d806389d668a43bb2bf8b123ed9075b5760dfb6cba8f7c62c53e1e51a3'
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
