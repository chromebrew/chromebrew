require 'buildsystems/cmake'

class Vulkan_headers < CMake
  description 'Vulkan header files'
  homepage 'https://www.khronos.org/vulkan'
  version '1.4.370'
  license 'Apache-2.0'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/KhronosGroup/Vulkan-Headers.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '927bc8cd3cc85edcebd15dd3f085378fe404b9309c0f343ff34c1ee9ac6d15a6',
     armv7l: '927bc8cd3cc85edcebd15dd3f085378fe404b9309c0f343ff34c1ee9ac6d15a6',
     x86_64: 'cf73170d8467c5277a2c2eef457166ab754ce6d75665b29b96713f24e1d75e68'
  })
end
