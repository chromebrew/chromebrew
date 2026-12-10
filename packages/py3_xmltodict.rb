require 'buildsystems/pip'

class Py3_xmltodict < Pip
  description 'XMLtoDict makes working with XML feel like you are working with JSON.'
  homepage 'https://github.com/martinblech/xmltodict/'
  version "1.1.1-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '1e9e32d10795f1d4fb4595298c00e229edbb72e50c59b1a9f59b7bd57daad27a',
     armv7l: '1e9e32d10795f1d4fb4595298c00e229edbb72e50c59b1a9f59b7bd57daad27a',
       i686: '20c90ceff85dad53b31866a05d0a240952e1e8b80532b2c22b92e7f544eea09e',
     x86_64: '484c0fdbb11cec4953867dcfbce2d6753f7722682cc48bddde1ed75cf298ff5b'
  })

  depends_on 'python3' => :logical

  no_source_build
end
