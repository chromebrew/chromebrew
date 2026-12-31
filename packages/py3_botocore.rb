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
    aarch64: '019856def3c02b51b77b62ed2bfaa360d653158c86925189870e13a79aa80c4c',
     armv7l: '019856def3c02b51b77b62ed2bfaa360d653158c86925189870e13a79aa80c4c',
       i686: 'dd16f329e5ebe61a33e1cb675fa45ce0ae5021626f144c42d5409480f173fca8',
     x86_64: '7c2a44f9e66ed432ccf7332aec1f956add21b59c075f5b5bde4b4a1c50d363a9'
  })

  depends_on 'python3' => :logical

  no_source_build
end
