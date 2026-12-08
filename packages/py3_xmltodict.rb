require 'buildsystems/pip'

class Py3_xmltodict < Pip
  description 'XMLtoDict makes working with XML feel like you are working with JSON.'
  homepage 'https://github.com/martinblech/xmltodict/'
  version "1.1.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'ce13978e1111831751a6c0a4b4a42d43696e3e00655f390a074ab8b04d11e427',
     armv7l: 'ce13978e1111831751a6c0a4b4a42d43696e3e00655f390a074ab8b04d11e427',
       i686: '12d632d8ea8612b6e0a0ad621eaaae4bab1dd53dc0fe57543d7260fd75b68291',
     x86_64: '5dfc6db9fce857ffbbadc0a540147569d74ff4baa8e597f78551c39110bce615'
  })

  depends_on 'python3' => :logical

  no_source_build
end
