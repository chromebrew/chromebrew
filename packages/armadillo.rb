require 'buildsystems/cmake'

class Armadillo < CMake
  description 'Armadillo is a high quality linear algebra library (matrix maths) for the C++ language, aiming towards a good balance between speed and ease of use'
  homepage 'https://arma.sourceforge.net/'
  version '15.8.1'
  license 'Apache-2.0'
  compatibility 'all'
  source_url "https://downloads.sourceforge.net/project/arma/armadillo-#{version}.tar.xz"
  source_sha256 '16f3248cb9c6479ee99e0e7e8e50a1b2f9597b1a0a7190861a7552b8516263a2'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '6dd52d100511290d5969ca8c11ebfd4b46209682ae423c14455981b7474aa2ca',
     armv7l: '6dd52d100511290d5969ca8c11ebfd4b46209682ae423c14455981b7474aa2ca',
       i686: '59d8c7862ae60b639a9fbea6119d5c3aa140af47637304af7d978d5f9d23b9be',
     x86_64: '991dda8157d58b46d4afafb25c55434135c9232756ef8fef68849152a869ce67'
  })

  depends_on 'arpack_ng' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'hdf5' => :build
  depends_on 'lapack' => :library
  depends_on 'openblas' => :library
  depends_on 'superlu' => :library

  cmake_options "-DARPACK_LIBRARY=#{CREW_LIB_PREFIX}/libarpack#{'64' if ARCH == 'x86_64'}.so"
end
