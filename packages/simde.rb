require 'buildsystems/meson'

class Simde < Meson
  description "Implementations of SIMD instruction sets for systems which don't natively support them."
  homepage 'https://simd-everywhere.github.io/blog/'
  version '0.8.4'
  license 'MIT'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/simd-everywhere/simde.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7deea63c301be5932760716390d7c2d809f327e28a4b6aea11331af4c31e4bc8',
     armv7l: '7deea63c301be5932760716390d7c2d809f327e28a4b6aea11331af4c31e4bc8',
     x86_64: 'ae214e60954bf3accc278f3f48a409b89be3ed9e2a393395f811aa277bb04843'
  })

  depends_on 'glibc' # R
end
