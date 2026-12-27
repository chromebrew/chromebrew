require 'buildsystems/pip'

class Py3_imagesize < Pip
  description 'Imagesize gets image size from png/jpeg/jpeg2000/gif file.'
  homepage 'https://github.com/shibukawa/imagesize_py/'
  version "2.0.1-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '145065f91c4f9a53f9ae49da4680020d188a70df899cc2549258669976053ab7',
     armv7l: '145065f91c4f9a53f9ae49da4680020d188a70df899cc2549258669976053ab7',
       i686: '1c3659ddcf11067a0b60bacd134ce8f986f6596de11902c2f38c3628f3d5ca07',
     x86_64: '16d996643b86f969a82db82fe220dea2b4d7c1bd03130a23c52ee055555f504b'
  })

  depends_on 'python3' => :logical

  no_source_build
end
