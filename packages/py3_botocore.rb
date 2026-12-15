require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.45.0-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '4254fa3babea33a47b50f2ff38cbf57b20baa0b17457c2fdc93ed3b930b207ba',
     armv7l: '4254fa3babea33a47b50f2ff38cbf57b20baa0b17457c2fdc93ed3b930b207ba',
       i686: '1d61a2504529419cac35bee325b7643ed482b0e50cbe7335eb324600a754ff65',
     x86_64: '4ee7da21df4fb663346e1392509eac9b6c1da31ca58ca3f0535a8f68a2e945ac'
  })

  depends_on 'python3' => :logical

  no_source_build
end
