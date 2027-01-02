require 'buildsystems/pip'

class Py3_nuitka < Pip
  description 'Nuitka is a Python to binary compiler written in Python. You feed it your Python app, it does a lot of clever things, and spits out an executable or extension module.'
  homepage 'https://nuitka.net/'
  version "4.5.2-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'a57c814101d34bb77896960256f9a561a3b9fc316718b20561f9a04c8c46fc92',
     armv7l: 'a57c814101d34bb77896960256f9a561a3b9fc316718b20561f9a04c8c46fc92',
       i686: 'fb02a7ff3410fb9d2f9a28e87bac2f764059b35e37fbc32d9c7ac67828af251b',
     x86_64: 'bf39d3cc0c299928b65153f3b69f9f940c93857587ea56c906f3186f93eaae1e'
  })

  depends_on 'python3' => :logical

  no_source_build
end
