require 'buildsystems/python'

class Duplicity < Python
  description 'Duplicity backs directories by producing encrypted tar-format volumes and uploading them to a remote or local file server.'
  homepage 'http://duplicity.nongnu.org/'
  version '3.2.2'
  license 'GPL-2.0+'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://gitlab.com/duplicity/duplicity.git'
  git_hashtag "rel.#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8f00409657f22150938ea1e66cacdb411180d0f88fbe0eb9cfff19829f651b07',
     armv7l: '8f00409657f22150938ea1e66cacdb411180d0f88fbe0eb9cfff19829f651b07',
     x86_64: 'd658b8d0dfadc8ceca101ac61e8cfb0b17895ab3ad632ce09f997072465914ad'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gnupg' => :library
  depends_on 'librsync' => :library
  depends_on 'openssh' => :library
  depends_on 'py3_fasteners' => :library
  depends_on 'py3_future' => :library
  depends_on 'python3' => :logical
end
