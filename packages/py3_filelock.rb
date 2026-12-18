require 'buildsystems/pip'

class Py3_filelock < Pip
  description 'FileLock implements a platform independent file lock in Python.'
  homepage 'https://github.com/tox-dev/filelock'
  version "4.6.2-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'ec9984c498921041885c1b47d8482fc4a67885ba810afd9a7cf193f4d4e2abc8',
     armv7l: 'ec9984c498921041885c1b47d8482fc4a67885ba810afd9a7cf193f4d4e2abc8',
       i686: 'e9d0ca3d85e32fd568211470ce4aac2fabd1af2621539b3ee8ca78335d1e0e36',
     x86_64: 'e5b804ae009a20ec19fedf42a9eb088e66ee93da2a130afafc85f37725ae62be'
  })

  depends_on 'py3_python_discovery' => :logical
  depends_on 'python3' => :logical

  no_source_build
end
