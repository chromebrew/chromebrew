require 'buildsystems/pip'

class Py3_platformdirs < Pip
  description 'A small Python package for determining appropriate platform-specific dirs.'
  homepage 'https://pypi.org/project/platformdirs'
  version "4.15.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '682b3b18143e5c22fdc4078b712f7bddb95051b559d6190aa91afe9c0f963cfa',
     armv7l: '682b3b18143e5c22fdc4078b712f7bddb95051b559d6190aa91afe9c0f963cfa',
       i686: '46b1f1c65fc4712246e4dc2d1d80d88c161e19fa47f07f60c04016612e4d65fb',
     x86_64: '655c07a39a92b4275a4de0bc423a5279fbefb6c6849a082d5fe63f81d78d4ca1'
  })

  depends_on 'python3' => :logical

  no_source_build
end
