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
    aarch64: '0de473af4937abbed8481fccc2ade0afb38b5db74afac29d2413542b321e8100',
     armv7l: '0de473af4937abbed8481fccc2ade0afb38b5db74afac29d2413542b321e8100',
       i686: '1be3b24d21ee146cbc1ef16c218aea70f8e54e1f878913e2b9c89ac8de7d4c7e',
     x86_64: 'c08abc7ff01116fad9f2906a3e7db23b178709b15df3974914dcfcd526feb729'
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
