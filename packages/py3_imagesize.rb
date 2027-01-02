require 'buildsystems/pip'

class Py3_imagesize < Pip
  description 'Imagesize gets image size from png/jpeg/jpeg2000/gif file.'
  homepage 'https://github.com/shibukawa/imagesize_py/'
  version "2.0.3-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '52eedc032561fc3d232edc57635ba069c69a8f1b5ff3c83302c5f6e61a85d600',
     armv7l: '52eedc032561fc3d232edc57635ba069c69a8f1b5ff3c83302c5f6e61a85d600',
       i686: 'cdf351e65919ca921de21159021d5f3a45bd8b7b8e6bd1712ee4b235820d040e',
     x86_64: '119b938aa01e2edecc259a9cb989424ac1f5a44d17bff4bbd8971b1fd3cc23b9'
  })

  depends_on 'python3' => :logical

  no_source_build
end
