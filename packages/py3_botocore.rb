require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.44.17-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '446f2dfb2b97b83372e12ac842f0c4a105452efb5afe322d36c1f943237c370d',
     armv7l: '446f2dfb2b97b83372e12ac842f0c4a105452efb5afe322d36c1f943237c370d',
       i686: 'f3ed0f5da6b18c4dd89f59b238d011fbef28aabc16063eb43e2d614446a63b8b',
     x86_64: '953ea737f7f4e27a56ceb036f2de36440bc52d154cdc63ba936cb872e0aeb668'
  })

  depends_on 'python3' => :logical

  no_source_build
end
