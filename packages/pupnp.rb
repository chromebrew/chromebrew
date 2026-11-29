require 'buildsystems/cmake'

class Pupnp < CMake
  description 'PUPnP is the Portable SDK for UPnP devices.'
  homepage 'https://pupnp.github.io/pupnp/'
  version '22.2.6'
  compatibility 'all'
  license 'BSD-3'
  source_url 'https://github.com/pupnp/pupnp.git'
  git_hashtag "release-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8fef6a37826e73111701801f79c30ff3124e4b56bc1eb479df6c2fd5ca776686',
     armv7l: '8fef6a37826e73111701801f79c30ff3124e4b56bc1eb479df6c2fd5ca776686',
       i686: '7835534ed219c716ba31ef21ee68c141a091b233622440c0daed85a07ee7ceb9',
     x86_64: '8a8f66df719f6122641ccea2ee9989e51e9eb1d13418cfbc83d7d1d661d0de88'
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
