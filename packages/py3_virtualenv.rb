require 'buildsystems/pip'

class Py3_virtualenv < Pip
  description 'Virtualenv is a Virtual Environment builder for Python.'
  homepage 'https://virtualenv.pypa.io/'
  version "21.17.4-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b2282ef54fd481fbee511017a24134f50012c4620e8dc978f321149efee9d75b',
     armv7l: 'b2282ef54fd481fbee511017a24134f50012c4620e8dc978f321149efee9d75b',
       i686: '67f87a95da9deaac0a6e871044af1eec2a6e0192599188f9bab4c7abd3c548f3',
     x86_64: 'a8d6707a47c23313a4ed02469a04fa0410fac0922b270cc7041e75fcb82cdf87'
  })

  depends_on 'py3_distlib'
  depends_on 'py3_platformdirs'
  depends_on 'py3_six'
  depends_on 'python3' => :logical

  no_source_build
end
