require 'buildsystems/pip'

class Py3_platformdirs < Pip
  description 'A small Python package for determining appropriate platform-specific dirs.'
  homepage 'https://pypi.org/project/platformdirs'
  version "4.14.10-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '13b05012149a31be0a7d26d39d630bcdf710c5738d1785b5161882b88fc8464e',
     armv7l: '13b05012149a31be0a7d26d39d630bcdf710c5738d1785b5161882b88fc8464e',
       i686: 'e9210d289a408a0a0c56a76ce697ef9353c5f6c61fda9f7d10c23faba5decdfc',
     x86_64: '87d8a5a51033c99efa992ec5f5c27bdce5db981841cb791e66d070043308a399'
  })

  depends_on 'python3' => :logical

  no_source_build
end
