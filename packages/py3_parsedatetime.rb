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
    aarch64: '13f85b5d05ddc4fb2ebd6221792479cd05e7a9a2f5638a12e89da10e1f6b61f5',
     armv7l: '13f85b5d05ddc4fb2ebd6221792479cd05e7a9a2f5638a12e89da10e1f6b61f5',
       i686: 'd16cf9518443f68bae2eea3fa6adcbceef6240fad8e88b2d83041e11c371b1d5',
     x86_64: 'cf8229647e484f4b03f1f2b904c27c4aa3d74b27613147f69eeb0e15004facc5'
  })

  depends_on 'python3' => :logical

  no_source_build
end
