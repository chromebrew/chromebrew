require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.44.19-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '92a0b2f47febd4257367ba51b96ff5c3870d5b5b0d6bcd93a04cb0733c01215c',
     armv7l: '92a0b2f47febd4257367ba51b96ff5c3870d5b5b0d6bcd93a04cb0733c01215c',
       i686: '960d480b4cac4d60a97904f9c896cc3070db8d7e1790d702fd30fbc545994b82',
     x86_64: '25f2e9fe3d961855285d6eec28fe75f902fd3bbb29d203e19215fb2c07a8a3e0'
  })

  depends_on 'python3' => :logical

  no_source_build
end
