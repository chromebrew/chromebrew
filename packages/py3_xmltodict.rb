require 'buildsystems/pip'

class Py3_xmltodict < Pip
  description 'XMLtoDict makes working with XML feel like you are working with JSON.'
  homepage 'https://github.com/martinblech/xmltodict/'
  version "1.0.5-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '9ec36941ac7e17f024a817f2ae345b1f3c609651eeabb684ecce2ceb6144f56c',
     armv7l: '9ec36941ac7e17f024a817f2ae345b1f3c609651eeabb684ecce2ceb6144f56c',
       i686: '47e3a8129f51863251ed074512f314ef26fa821a23be4b775595cf7e84aca390',
     x86_64: '78c6f1f057a71400760d5d246ba8680b47661f4e4cf32f1bfe9938c241d271f8'
  })

  depends_on 'python3' => :logical

  no_source_build
end
