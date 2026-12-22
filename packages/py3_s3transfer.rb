require 'buildsystems/pip'

class Py3_s3transfer < Pip
  description 'An Amazon S3 Transfer Manager'
  homepage 'https://github.com/boto/s3transfer'
  version "0.19.5-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '22c581301ef7e021e680ef55f326b1802ffb816ebf98d7d2198b2086a0d401c4',
     armv7l: '22c581301ef7e021e680ef55f326b1802ffb816ebf98d7d2198b2086a0d401c4',
       i686: 'f0d9246b8d59670de6e2bd469e420432d2cd53ec9a072d68a9f22d5b161b92d5',
     x86_64: '5c67174f618dd346ef5db77ba49a7214558c1158144ea710cb07f5fb1e03c6ee'
  })

  depends_on 'python3' => :logical

  no_source_build
end
