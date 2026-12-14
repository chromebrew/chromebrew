require 'buildsystems/cmake'

class Woff2 < CMake
  description 'Web Open Font Format (WOFF) is an open format for using fonts on the Web.'
  homepage 'https://github.com/google/woff2'
  version '1.0.3'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/google/woff2.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b6abbaecf03b501cc53556bb175999b20e231556dc8fa67215a79fba7919b7bc',
     armv7l: 'b6abbaecf03b501cc53556bb175999b20e231556dc8fa67215a79fba7919b7bc',
       i686: '80031339fffd2139174d9d22b43890cfceeb62f9f00006616571b4ff257a3d1d',
     x86_64: '323bfc898809d59e5ebbca829b13f0544dc6d48e9ccda5b262668900d31680eb'
  })

  depends_on 'brotli' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
end
