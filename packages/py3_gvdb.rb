require 'buildsystems/pip'

class Py3_gvdb < Pip
  description 'Python client for GVDB distributed vector database'
  homepage 'https://github.com/JonathanBerhe/gvdb'
  version "0.39.1-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '9e2ba5a23629d99fafd42a44e79f3067c426eb28bec82c7d06eeb854c870d5ed',
     armv7l: '9e2ba5a23629d99fafd42a44e79f3067c426eb28bec82c7d06eeb854c870d5ed',
       i686: 'f01e7a70e8f769d930d1e60e58c7568476ab7fbc2f87259d77402297681d4abc',
     x86_64: '217c98f646c743d27e316fd31ec470acbf5ffe39ec7b63ad3e8c6c6c48030da7'
  })

  depends_on 'python3' => :logical

  no_source_build
end
