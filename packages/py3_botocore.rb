require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.44.15-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8f8d07e19df12bbdcec0a111ad58db3c6b25dd80fc6746bcf3cc37045e2ef57e',
     armv7l: '8f8d07e19df12bbdcec0a111ad58db3c6b25dd80fc6746bcf3cc37045e2ef57e',
       i686: 'b377da2521744d6cc6f6628792a70f0d9824b0f690346bd1fcf4e3813c592a6e',
     x86_64: '48ffdae48b69ab78d1977044cb3442b1614089d0fccb08bc9058d8a9856a97a1'
  })

  depends_on 'python3' => :logical

  no_source_build
end
