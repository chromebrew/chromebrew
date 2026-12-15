require 'buildsystems/pip'

class Py3_s3transfer < Pip
  description 'An Amazon S3 Transfer Manager'
  homepage 'https://github.com/boto/s3transfer'
  version "0.19.4-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7d350e57f8dde6d1b5abe19e539332ccad5a853b553bf23303cd735c260e0e62',
     armv7l: '7d350e57f8dde6d1b5abe19e539332ccad5a853b553bf23303cd735c260e0e62',
       i686: 'd0b94b69a067b66b7d93db11412e3fb4a0e525011b268ff895d3bd1d1bcf796c',
     x86_64: '4405a932079cad2631b1c3d394e64c54c8d305556d7bec76d91002521b31229c'
  })

  depends_on 'python3' => :logical

  no_source_build
end
