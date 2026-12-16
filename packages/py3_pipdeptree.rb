require 'buildsystems/pip'

class Py3_pipdeptree < Pip
  description 'Displays a dependency tree of the installed Python packages.'
  homepage 'https://github.com/naiquevin/pipdeptree/'
  version "4.2.23-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '42035f46355d596baee17302266be6786632d3bd22669ce1f6596a9107e1a7b1',
     armv7l: '42035f46355d596baee17302266be6786632d3bd22669ce1f6596a9107e1a7b1',
       i686: '9b38af60abc8eab6c792cfe8a17f9fba7a318509c3c3141cc3f2b0805c40975c',
     x86_64: 'e34b6ae1c6e813c89acf3dead9aae82066d1f6ed277df2f72494926cd5fa6128'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end
