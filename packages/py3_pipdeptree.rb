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
    aarch64: '0d7e9f8d05297353a02e90d49318cdeb85fca616ce45afaf55eed41af5cd33ed',
     armv7l: '0d7e9f8d05297353a02e90d49318cdeb85fca616ce45afaf55eed41af5cd33ed',
       i686: '5ebce5c9381907f67646b11efd5c6c38c9def8ac96f577698a2dfeab552d4a4b',
     x86_64: '6fc7af9bbaa8186d006163d866a9e47d53841650b7fc9eaed608a7032c51e732'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end
