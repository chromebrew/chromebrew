require 'buildsystems/pip'

class Py3_parsedatetime < Pip
  description 'Parse human-readable date/time strings'
  homepage 'https://github.com/bear/parsedatetime/'
  version "2.8.1-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '0cc2dedd2162d9f6052f264690e4d2d74cf6e9b94c1f6013e4da52a6bca7dd3e',
     armv7l: '0cc2dedd2162d9f6052f264690e4d2d74cf6e9b94c1f6013e4da52a6bca7dd3e',
       i686: 'c70793bd5075ef9738a5f0145856c89e5117fa62f9bb661b25a8b2d0e74376a6',
     x86_64: '0b3d743b9e7bcea4c6372239e276f3b98689df56cda996c9d81e4131f176731d'
  })

  depends_on 'python3' => :logical

  no_source_build
end
