require 'buildsystems/pip'

class Py3_python_discovery < Pip
  description 'Python interpreter discovery'
  homepage 'https://github.com/tox-dev/python-discovery'
  version "1.9.8-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b682d9384dc3cf6ca095997eb24c231283da7bbc85c3a87c7582928b9375316f',
     armv7l: 'b682d9384dc3cf6ca095997eb24c231283da7bbc85c3a87c7582928b9375316f',
       i686: '2f382843f7e5dbabd3857a1afc6771901294f1903c7561672576ec9eae199fa0',
     x86_64: '61ea21f9d77a37254dd2cf0481fcc1e700578dc54185b7cfe39f288e775213c0'
  })

  depends_on 'python3' => :logical

  no_source_build
end
