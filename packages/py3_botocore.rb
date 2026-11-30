require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.44.14-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'a198924001fd75dec4299524d3d40a2b68969d242e748ed047435ffa77b902b4',
     armv7l: 'a198924001fd75dec4299524d3d40a2b68969d242e748ed047435ffa77b902b4',
       i686: 'c6551e2f6b77a854a9326f1eb9789d127bea51465c690a976e8b59ba9e640cf4',
     x86_64: '099d8c2b7f7375202489c949b0509217499986665bbc50faf4921644f0bf539b'
  })

  depends_on 'python3' => :logical

  no_source_build
end
