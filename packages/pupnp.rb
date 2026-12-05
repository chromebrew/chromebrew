require 'buildsystems/cmake'

class Pupnp < CMake
  description 'PUPnP is the Portable SDK for UPnP devices.'
  homepage 'https://pupnp.github.io/pupnp/'
  version '22.3.0'
  compatibility 'all'
  license 'BSD-3'
  source_url 'https://github.com/pupnp/pupnp.git'
  git_hashtag "release-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'aa8975aee571cab1046f597144bf14dbbfa16db99619e298614cb2b60794edd7',
     armv7l: 'aa8975aee571cab1046f597144bf14dbbfa16db99619e298614cb2b60794edd7',
       i686: '97d3681cc0b61a752018e5d4b718d24adf32b567eba0f756cde67018782d8bda',
     x86_64: 'b2d42ca029bae7842ba320ddd02aaacdb88eaab1b4eba0abf35769e85242da3b'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gtest' => :build

  cmake_options "-DUPNP_ENABLE_TESTING=OFF -DGTest_DIR=#{CREW_LIB_PREFIX}/cmake/GTest"

  # Building tests fails.
  # Test failures on armv7l:
  # 50 - test-upnp-threadpool-overflow (Failed)
  # 51 - test-upnp-threadpool-overflow-static (Failed)
  # run_tests unless ARCH == 'armv7l'
end
