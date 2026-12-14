require 'buildsystems/pip'

class Py3_pipdeptree < Pip
  description 'Displays a dependency tree of the installed Python packages.'
  homepage 'https://github.com/naiquevin/pipdeptree/'
  version "4.2.21-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'eb12f2bc2a4029746cdde5992598b653138fdc76bb248838ff02138ac8cd8a47',
     armv7l: 'eb12f2bc2a4029746cdde5992598b653138fdc76bb248838ff02138ac8cd8a47',
       i686: 'ff1eb3607aa7ca4a7b06e70a2d407bb517e0f9ac9389663171b4e90f487d26f9',
     x86_64: '09743bf4ba1d4ec5aa21fe64e0ffff2ab048b3981430551e183fcf18e8702723'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end
