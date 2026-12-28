require 'buildsystems/pip'

class Py3_gvdb < Pip
  description 'Python client for GVDB distributed vector database'
  homepage 'https://github.com/JonathanBerhe/gvdb'
  version "0.40.0-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '411e0dcd3f1c59c7fe103911be37318e79ae8d4a37f1226041fa67a4c890acfb',
     armv7l: '411e0dcd3f1c59c7fe103911be37318e79ae8d4a37f1226041fa67a4c890acfb',
       i686: '2847f4f01a12513221464b23c5d088a395df36342e64cf7be242f3c5928402e2',
     x86_64: '33c1c07b85d07ef25343875b32d10cd1cbeb1cc5f6982866a9e651437364b554'
  })

  depends_on 'python3' => :logical

  no_source_build
end
