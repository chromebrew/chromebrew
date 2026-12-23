require 'buildsystems/pip'

class Py3_pygments < Pip
  description 'Python Syntax Highlighter'
  homepage 'https://pygments.org/'
  version "2.21.1-#{CREW_PY_VER}"
  license 'BSD-2'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '214c7451b34a71784c6f20cb54586379693d72a1874261d3a9d103d41672db96',
     armv7l: '214c7451b34a71784c6f20cb54586379693d72a1874261d3a9d103d41672db96',
       i686: 'ab91b3054f09ed5e79e1ab6e7e62207ade8b8dc75b0ba93cdd91f87cd63956e4',
     x86_64: '8550899ca075824ccc79a1e261602cc8a0b0ead05008cb25a97837d5a6b2c056'
  })

  depends_on 'python3' => :logical

  no_source_build
end
