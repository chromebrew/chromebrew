require 'buildsystems/pip'

class Py3_filelock < Pip
  description 'FileLock implements a platform independent file lock in Python.'
  homepage 'https://github.com/tox-dev/filelock'
  version "4.5.3-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'be75c26b82773b9b6c5897c788c58b3b51443288eeb18eb36dd4f0d8db33d699',
     armv7l: 'be75c26b82773b9b6c5897c788c58b3b51443288eeb18eb36dd4f0d8db33d699',
       i686: '28e3739ab39b6b81d22caf20fe087262058b45a73d7237b0fab8f2f2f083dd59',
     x86_64: '87ab862c46d18ad59982da566679ae44e9df2611343fc69fb246f8e86777e095'
  })

  depends_on 'py3_python_discovery' => :logical
  depends_on 'python3' => :logical

  no_source_build
end
