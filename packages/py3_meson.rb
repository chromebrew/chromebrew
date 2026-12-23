require 'buildsystems/pip'

class Py3_meson < Pip
  description 'Meson is an open source build system meant to be both extremely fast and user friendly.'
  homepage 'https://mesonbuild.com/'
  version "1.13.1-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '93e76a8fb335ce11371f94a4b38c4e061c5003c43f7afcc0e5deae1108ad1b24',
     armv7l: '93e76a8fb335ce11371f94a4b38c4e061c5003c43f7afcc0e5deae1108ad1b24',
       i686: '740a0ff83deb9e52edfc00da5298ea093a2bf3ab58b95eb0a1bbca8253462b91',
     x86_64: '940bd83abf79967e819c901e48dc7ce3c8891c1a889fe362deb70b6e9fb68325'
  })

  depends_on 'ninja'
  depends_on 'python3'
  depends_on 'python3' => :logical

  no_source_build
end
