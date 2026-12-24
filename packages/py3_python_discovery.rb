require 'buildsystems/pip'

class Py3_python_discovery < Pip
  description 'Python interpreter discovery'
  homepage 'https://github.com/tox-dev/python-discovery'
  version "1.9.16-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'f170373c43aa30f7778016981c632b5ec5bb1901cbf4d74c896e11a68b2e9b13',
     armv7l: 'f170373c43aa30f7778016981c632b5ec5bb1901cbf4d74c896e11a68b2e9b13',
       i686: '1ce7c6054be2c045d27767e1baf40542184441642e86ed0ab9bf0771ef5c337c',
     x86_64: 'b2373cf8adfcfca99bb91a52aac58b722e89e01c011cca380397d38c9edf0bd9'
  })

  depends_on 'python3' => :logical

  no_source_build
end
