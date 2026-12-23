require 'buildsystems/pip'

class Py3_parsedatetime < Pip
  description 'Parse human-readable date/time strings'
  homepage 'https://github.com/bear/parsedatetime/'
  version "2.7-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '0e0fe26c2651dee5abdf2d56bee5225dc77ee4024b6c041c6946fd7eba8138f3',
     armv7l: '0e0fe26c2651dee5abdf2d56bee5225dc77ee4024b6c041c6946fd7eba8138f3',
       i686: '91a43fa9b83186fd30304607d7db2ca57720c69c4e6cf62dc533e2402c28e6c4',
     x86_64: '140eb4e0f18555e2086643d06b5f03f4c7b1088bedd90c600f3e7694fbadc597'
  })

  depends_on 'python3' => :logical

  no_source_build
end
