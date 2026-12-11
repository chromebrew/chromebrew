require 'buildsystems/pip'

class Py3_distlib < Pip
  description 'Distlib provides distribution utilities for Python packages.'
  homepage 'https://bitbucket.org/pypa/distlib/'
  version "0.4.5-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8174206d271d0ff7587497fa9d62bd913a2bdc83777b64c39a1cad538cd2dc66',
     armv7l: '8174206d271d0ff7587497fa9d62bd913a2bdc83777b64c39a1cad538cd2dc66',
       i686: '331ea07c8c7a69a612a8de023d5fb268aa132457cabb6ae32df86fd9af5c6881',
     x86_64: 'c93aef5d69f2ffa5342df255549901a026a5f3872773d3a072d068a0a6b0eadd'
  })

  depends_on 'python3' => :logical

  no_source_build
end
