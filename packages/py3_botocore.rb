require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.44.21-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8b1889be2f6111005e69aaf8db4d47b70fa10c827d965ca45f1c005561b9fc1e',
     armv7l: '8b1889be2f6111005e69aaf8db4d47b70fa10c827d965ca45f1c005561b9fc1e',
       i686: 'd0ab8210361cb7fe1c3ea0ea3bbd64de647f820b51f791f6ed028891d606c311',
     x86_64: 'b3f4fc322a3e4ea1404bcf089f466fcdee3149b6799178484f0acd2777fbdf47'
  })

  depends_on 'python3' => :logical

  no_source_build
end
