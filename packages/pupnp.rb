require 'buildsystems/cmake'

class Pupnp < CMake
  description 'PUPnP is the Portable SDK for UPnP devices.'
  homepage 'https://pupnp.github.io/pupnp/'
  version '22.4.1'
  compatibility 'all'
  license 'BSD-3'
  source_url 'https://github.com/pupnp/pupnp.git'
  git_hashtag "release-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'f1d1eda5154fc3f1516f2d35081ae2d4c88d56c78f126d877482cbd62ff6bd6a',
     armv7l: 'f1d1eda5154fc3f1516f2d35081ae2d4c88d56c78f126d877482cbd62ff6bd6a',
       i686: 'bc6219e60064ee7c2f22222e2eb5e736d9305244f75360615794e1bd715ec838',
     x86_64: '18b4867a36d9d7c42da7c1557a0cbad57ba8c74bca42cc27cfc85896b75aa16f'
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
