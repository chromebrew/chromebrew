require 'buildsystems/pip'

class Py3_urwid < Pip
  description 'Urwid is a full-featured console user interface library.'
  homepage 'http://urwid.org/'
  version "5.3.0-#{CREW_PY_VER}"
  license 'LGPL-2.1'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '033c7a9dc1a6b2176f94615d089bea3b432da1e0fb06135657ad27430c21e0ba',
     armv7l: '033c7a9dc1a6b2176f94615d089bea3b432da1e0fb06135657ad27430c21e0ba',
       i686: '1464e1f2307761754a7baf22066094d1b3087f630a31bad6baaaa949b8f2bf71',
     x86_64: 'bae3ffefd3e4af6a52a0921a56554dba2939ece8114f640343e2a4a2022b536b'
  })

  depends_on 'glibc' # R
  depends_on 'python3' => :logical

  no_source_build
end
