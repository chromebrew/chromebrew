require 'buildsystems/cmake'

class Extra_cmake_modules < CMake
  description 'Extra modules and scripts for CMake.'
  homepage 'https://invent.kde.org/frameworks/extra-cmake-modules'
  version '6.33.0'
  license 'GPL-3'
  compatibility 'all'
  source_url 'https://invent.kde.org/frameworks/extra-cmake-modules.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'fdcb50fe5a95f21802e173e5f1d61c2e59191fac1920dab1d0cb5aacfec8271a',
     armv7l: 'fdcb50fe5a95f21802e173e5f1d61c2e59191fac1920dab1d0cb5aacfec8271a',
       i686: '00de9c05a41f4b7bc4654d5cac9c2762df2462018bd4bd036dbd40fabaa333f0',
     x86_64: '7da389d10e6cf46315e48a86a64e48e04c35dfc34c281058c7585b88a37dc9f5'
  })

  depends_on 'sphinx' => :build
end
