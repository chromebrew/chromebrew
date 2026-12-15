require 'buildsystems/pip'

class Py3_python_discovery < Pip
  description 'Python interpreter discovery'
  homepage 'https://github.com/tox-dev/python-discovery'
  version "1.9.14-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'daf786dacddd8e29d49b3eea89500cc042a6553163f9bb5d054b7d753682b8cf',
     armv7l: 'daf786dacddd8e29d49b3eea89500cc042a6553163f9bb5d054b7d753682b8cf',
       i686: '0333b0e615922e495fe403d71482609e8c22c4f31720a2255cda2c3bca0acf1d',
     x86_64: 'c972d39d31add99d712c4b6c0df0955b671259e98057b873c0c49f7ae2e5b49a'
  })

  depends_on 'python3' => :logical

  no_source_build
end
