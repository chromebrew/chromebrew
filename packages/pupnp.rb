require 'buildsystems/cmake'

class Pupnp < CMake
  description 'PUPnP is the Portable SDK for UPnP devices.'
  homepage 'https://pupnp.github.io/pupnp/'
  version '22.5.0'
  compatibility 'all'
  license 'BSD-3'
  source_url 'https://github.com/pupnp/pupnp.git'
  git_hashtag "release-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '31f0d28d70c2a85a89efe1d11e688f833d5265fc90f1c5e717303c9a11065051',
     armv7l: '31f0d28d70c2a85a89efe1d11e688f833d5265fc90f1c5e717303c9a11065051',
       i686: 'fe82e92305f4f5ec359fb46f678216e7a919f39a9b9d9fd5a39e23d1a1a95cdb',
     x86_64: 'fd3e9b19633ecd72755ae0b3efc1a31a7e558305a4bc2e4c3e809045cd81bcd7'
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
