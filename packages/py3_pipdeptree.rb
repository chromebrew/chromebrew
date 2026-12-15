require 'buildsystems/pip'

class Py3_pipdeptree < Pip
  description 'Displays a dependency tree of the installed Python packages.'
  homepage 'https://github.com/naiquevin/pipdeptree/'
  version "4.2.22-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3b68879540a9669436965551049218a82b96bbfd509affc4bbbfd78be85d3cf1',
     armv7l: '3b68879540a9669436965551049218a82b96bbfd509affc4bbbfd78be85d3cf1',
       i686: 'af1f4ec874a369d1efd55c68ae3008982b503b6ad71f76658f3a8f66f3115531',
     x86_64: '881bb4862ed609a5fb6532670f2e05346ee03c54b6c1ff871d2e5e5f5b085912'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end
