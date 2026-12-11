require 'buildsystems/pip'

class Py3_virtualenv < Pip
  description 'Virtualenv is a Virtual Environment builder for Python.'
  homepage 'https://virtualenv.pypa.io/'
  version "21.17.3-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c753f0621dfff4090dd22fcbad68e2f89b0652d4db2876ec57736a6b60b6bff7',
     armv7l: 'c753f0621dfff4090dd22fcbad68e2f89b0652d4db2876ec57736a6b60b6bff7',
       i686: '9f88f8358c87e773e9870cfb601e1c8891672d7f9eedb0b0f0747421227b6a70',
     x86_64: '1e889f07a32d094f1ce9c9ecc132fef0d7d0f92bfdde682f504d53cf1723e582'
  })

  depends_on 'py3_distlib'
  depends_on 'py3_platformdirs'
  depends_on 'py3_six'
  depends_on 'python3' => :logical

  no_source_build
end
