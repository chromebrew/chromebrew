require 'buildsystems/pip'

class Py3_streamlit < Pip
  description 'A faster way to build and share data apps'
  homepage 'https://streamlit.io/'
  version "1.68.0-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c8c1535f826970a5979e586729012cc32944ccf65e103861ef6c29b6a5d7c8cf',
     armv7l: 'c8c1535f826970a5979e586729012cc32944ccf65e103861ef6c29b6a5d7c8cf',
       i686: '3ef1c71a64851b9e5d5db200d27181fe3b8e42aec52d56e67c8bded7e89b3080',
     x86_64: '5b47d78d6db01cd7f50df729685ce10e087911588c1085fcd4aeb4e8eb83f91a'
  })

  depends_on 'python3' => :logical

  no_source_build
end
