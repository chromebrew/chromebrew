require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.44.22-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'bf5bb439deaf7bd3c6e068d51c330df618db2d789bc8c819aa7b46820cbc7c97',
     armv7l: 'bf5bb439deaf7bd3c6e068d51c330df618db2d789bc8c819aa7b46820cbc7c97',
       i686: '0658fc04b3da1ab2cde6682c19f0a5727a85174edea881397a7b8eea980d96ec',
     x86_64: 'b6a62d46240c4a5ed8e89702c28066961c18a13fb4188fb2fc0eecf9fcf2349a'
  })

  depends_on 'python3' => :logical

  no_source_build
end
