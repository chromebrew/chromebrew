require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.45.11-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b87cc5c843264f476e3d456b065c8e68ac21d09bd3d7484ff5e73242ab715635',
     armv7l: 'b87cc5c843264f476e3d456b065c8e68ac21d09bd3d7484ff5e73242ab715635',
       i686: 'c0a14223b009d74e52976712b02e234bd93655ddfd55ef43c96d964ae4cd8210',
     x86_64: 'f14bce0d70a19bebab70df531071c11899aa5ee84179142c54b2bee194447c0b'
  })

  depends_on 'python3' => :logical

  no_source_build
end
