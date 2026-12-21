require 'buildsystems/cmake'

class Cmake_extras < CMake
  description 'A collection of add-ons for the CMake build tool.'
  homepage 'https://gitlab.com/ubports/development/core/cmake-extras'
  version '1.10'
  license 'GPLv3'
  compatibility 'all'
  source_url 'https://gitlab.com/ubports/development/core/cmake-extras.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5eb8581ced8cbdb1be7415436a46f2e90c3084e4cdd49d65488754bda233d2d1',
     armv7l: '5eb8581ced8cbdb1be7415436a46f2e90c3084e4cdd49d65488754bda233d2d1',
       i686: '8eb73daaec2f0ad0d6a5cd9705a89ad3572404cbcaf7dcd3966e85fd1f9c3ee7',
     x86_64: '2b5dcce47db28d8069037ccca7e9e2131ae5550ac866785f4f94a39194b4aabf'
  })
end
