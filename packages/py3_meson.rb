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
    aarch64: '1fc44bfe07c605cf4655ab16de8e855a7b135f8e304ee1c13ff8b83784b59b79',
     armv7l: '1fc44bfe07c605cf4655ab16de8e855a7b135f8e304ee1c13ff8b83784b59b79',
       i686: 'b10c398451c41c7cac26f634711894b43fcb1a910eee96c6c1faaa494ae9befa',
     x86_64: '7111b9c89f8696dd454c416c61b5f7f8ef5b3de555c302bf00a976b95b9e2228'
  })

  depends_on 'ninja'
  depends_on 'python3'
  depends_on 'python3' => :logical

  no_source_build
end
