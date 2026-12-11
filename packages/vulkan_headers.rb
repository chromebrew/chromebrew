require 'buildsystems/cmake'

class Vulkan_headers < CMake
  description 'Vulkan header files'
  homepage 'https://www.khronos.org/vulkan'
  version '1.4.371'
  license 'Apache-2.0'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/KhronosGroup/Vulkan-Headers.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c3f1c1c4adaf9fef560784022c369dcb6e3c5fef72957e415ad3b51edeb1f259',
     armv7l: 'c3f1c1c4adaf9fef560784022c369dcb6e3c5fef72957e415ad3b51edeb1f259',
     x86_64: 'e792e3c7135fc3ad59387ef945f29e341eabe26d63dc0c80259f6083935b0415'
  })
end
