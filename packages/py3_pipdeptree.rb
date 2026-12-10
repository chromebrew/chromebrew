require 'buildsystems/pip'

class Py3_pipdeptree < Pip
  description 'Displays a dependency tree of the installed Python packages.'
  homepage 'https://github.com/naiquevin/pipdeptree/'
  version "4.2.19-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'bca61b41abc58a2436dbfb1e0a149aeb8883f580c1510465b5a9ac948948433d',
     armv7l: 'bca61b41abc58a2436dbfb1e0a149aeb8883f580c1510465b5a9ac948948433d',
       i686: 'a78918677a4caefbd444227331d842940538fc9467c7ba0f8f274d65f5a09c2f',
     x86_64: '0577ea5c6f1e1f26d25695b3190e847f158e7916513ccca9d1201ca25ac1e4b0'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end
