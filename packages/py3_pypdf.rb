require 'buildsystems/pip'

class Py3_pypdf < Pip
  description 'A pure-python PDF library capable of splitting, merging, cropping, and transforming the pages of PDF files.'
  homepage 'https://github.com/py-pdf/pypdf'
  version "7.4.2-#{CREW_PY_VER}"
  license 'BSD-3-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '37b31e1cb0cf163e19391b6c70b8dc320ef75f469a243b393680d762c6600feb',
     armv7l: '37b31e1cb0cf163e19391b6c70b8dc320ef75f469a243b393680d762c6600feb',
       i686: '79aa71b22347225ec81a032462347dd5f498d62642bd27795e09b91b4458f82d',
     x86_64: '453d7d60314b0845051e1ebfa89d9b73fbcc964333929655ae004c21fe9d35e2'
  })

  depends_on 'python3'
  depends_on 'python3' => :logical

  no_source_build
end
