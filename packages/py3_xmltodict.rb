require 'buildsystems/pip'

class Py3_xmltodict < Pip
  description 'XMLtoDict makes working with XML feel like you are working with JSON.'
  homepage 'https://github.com/martinblech/xmltodict/'
  version "1.1.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5842dba48b7a98e0e6b795182f4a5860296fd89174167540e556fef158379322',
     armv7l: '5842dba48b7a98e0e6b795182f4a5860296fd89174167540e556fef158379322',
       i686: '01618b3fdb07e886bd3fc2173ea8d58d9b84ba99f672d7e99d771dea1090e1ca',
     x86_64: '0acb882691f0fbe2f980249c2a24544c948da6552e2be25ee15dffce80c19bcf'
  })

  depends_on 'python3' => :logical

  no_source_build
end
