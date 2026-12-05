require 'buildsystems/pip'

class Py3_python_discovery < Pip
  description 'Python interpreter discovery'
  homepage 'https://github.com/tox-dev/python-discovery'
  version "1.9.10-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'dab815d44563e42981a3ec7043c71312d27590327ceeb17c928dddbb621d2758',
     armv7l: 'dab815d44563e42981a3ec7043c71312d27590327ceeb17c928dddbb621d2758',
       i686: '44502a9802e46e27bed436d730cdb20aaf26a665605b4732e64604567a6c8386',
     x86_64: 'df94eb8134b4cbaf35d3ff888cf5c68ceec6f5c13aea186b88ca7c34bead21ab'
  })

  depends_on 'python3' => :logical

  no_source_build
end
