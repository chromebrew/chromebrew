require 'buildsystems/pip'

class Py3_soupsieve < Pip
  description 'CSS selector library designed to be used with Beautiful Soup 4.'
  homepage 'https://github.com/facelessuser/soupsieve'
  version "4.1.5-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '2802d6c00f316fa74510a78e9c59cf81170b3dd52d35056e9785331463d6c9e4',
     armv7l: '2802d6c00f316fa74510a78e9c59cf81170b3dd52d35056e9785331463d6c9e4',
       i686: '8c2f18bf97b5af27a3cb448cbd7a8d83e6e919dbcf1706c660210dee76eb0c7a',
     x86_64: '43d038a67c4b006788e8c16d9cc5cd1415e05ea43457c86d69d72cdfe494db77'
  })

  depends_on 'python3' => :logical

  no_source_build
end
