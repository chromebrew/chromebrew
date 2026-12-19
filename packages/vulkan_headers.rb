require 'buildsystems/cmake'

class Vulkan_headers < CMake
  description 'Vulkan header files'
  homepage 'https://www.khronos.org/vulkan'
  version '1.4.372'
  license 'Apache-2.0'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/KhronosGroup/Vulkan-Headers.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '494dd334264394be7421484f8851fc1a648d8d863f5eccbd351514e8410be936',
     armv7l: '494dd334264394be7421484f8851fc1a648d8d863f5eccbd351514e8410be936',
     x86_64: '767a2acf44e37e8aa2b8c82521a90c2f7e3150c369e7a741547c628e919565f7'
  })
end
