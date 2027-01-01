require 'buildsystems/pip'

class Py3_attrs < Pip
  description 'Attrs removes the need to implement object protocols in classes.'
  homepage 'https://www.attrs.org/'
  version "26.2.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '1c5ee271f31f0231924a560a4de64bd8183b34abc90860d2f1228f297f62f106',
     armv7l: '1c5ee271f31f0231924a560a4de64bd8183b34abc90860d2f1228f297f62f106',
       i686: '164af6186a6b6ed8db060447a4594e420b05bc54af778a61fb4701ed74430137',
     x86_64: 'a72bdd93f5c03dac455730f9d18ca3f5099431da11110f6b19bb85169fdd0814'
  })

  depends_on 'py3_hatch_vcs' => :build
  depends_on 'py3_hatchling' => :build
  depends_on 'python3' => :logical

  no_source_build
end
