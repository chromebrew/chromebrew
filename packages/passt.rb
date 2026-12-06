require 'buildsystems/autotools'

class Passt < Autotools
  description 'Plug A Simple Socket Transport'
  homepage 'https://passt.top/passt/about/'
  version '2026_12_04.a39d958'
  license 'MIT'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://passt.top/passt'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '34f9a049b134c023e068db62a84b7d225b3e8b129b6297a66a41cc84e7a2cdca',
     armv7l: '34f9a049b134c023e068db62a84b7d225b3e8b129b6297a66a41cc84e7a2cdca',
     x86_64: 'd7127e14bf6f12ae35a6f26e710be0625a6732d360e00aebc81df76db52c9b3c'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  autotools_skip_configure
end
