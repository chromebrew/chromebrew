require 'buildsystems/cmake'

class Expat < CMake
  description 'James Clark\'s Expat XML parser library in C.'
  homepage 'https://github.com/libexpat/libexpat'
  version '2.11.0'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/libexpat/libexpat.git'
  git_hashtag "R_#{version.gsub('.', '_')}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'f2829be94ab58a38ab03fca0031b28996d395cbed4fba7bf5312a43ffffc0c71',
     armv7l: 'f2829be94ab58a38ab03fca0031b28996d395cbed4fba7bf5312a43ffffc0c71',
       i686: '7ba510ccd86b903e3a6b29c530485ba4a17671cbcf41667b1dd86fdcbb47d048',
     x86_64: 'b2ae8b65f1920f608a2e777d9cdb6b965c55a97c4e08d141abfdbb0ac6a4dd0e'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  run_tests

  cmake_build_relative_dir 'expat'
  cmake_options "-DEXPAT_BUILD_DOCS=OFF \
          -DEXPAT_BUILD_EXAMPLES=OFF \
          -DBUILD_SHARED_LIBS=ON \
          #{'-DEXPAT_DEV_URANDOM=ON' if ARCH == 'i686'}"
end
