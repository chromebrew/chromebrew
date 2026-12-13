require 'buildsystems/pip'

class Py3_python_discovery < Pip
  description 'Python interpreter discovery'
  homepage 'https://github.com/tox-dev/python-discovery'
  version "1.9.12-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '90329b670aba9a7959af955f6060c41cfabf2baeb83f847fa565698968d2ea45',
     armv7l: '90329b670aba9a7959af955f6060c41cfabf2baeb83f847fa565698968d2ea45',
       i686: '4827f7007befb304170ff0c6fde914e9a748cf5392265ce31c50305e0312b829',
     x86_64: '756df5f3ef8598eaa936688cdff14747c3457cc4e6588d7036572ead0bc5a138'
  })

  depends_on 'python3' => :logical

  no_source_build
end
