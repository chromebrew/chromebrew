require 'buildsystems/autotools'

class Passt < Autotools
  description 'Plug A Simple Socket Transport'
  homepage 'https://passt.top/passt/about/'
  version '2026_12_23.4f22a85'
  license 'MIT'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://passt.top/passt'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e660cfdd23a1d4ede3f2b28fd1c47ac2c3006a983e158ea5726b56b2a4ea639c',
     armv7l: 'e660cfdd23a1d4ede3f2b28fd1c47ac2c3006a983e158ea5726b56b2a4ea639c',
     x86_64: '9060e5ec83501da93d6364d98a3c1546caed8f15adca7f171db71f55714dc92e'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  autotools_skip_configure
end
