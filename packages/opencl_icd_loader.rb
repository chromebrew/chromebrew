require 'buildsystems/cmake'

class Opencl_icd_loader < CMake
  description 'OpenCL Installable Client Driver ICD Loader'
  homepage 'https://github.com/KhronosGroup/OpenCL-ICD-Loader'
  version '2026.12.21'
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/KhronosGroup/OpenCL-ICD-Loader.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e49d252f512fba4189cac1dc5e34b3a44f66de6f5d3f52469c1dd57ad6d30e7d',
     armv7l: 'e49d252f512fba4189cac1dc5e34b3a44f66de6f5d3f52469c1dd57ad6d30e7d',
       i686: '7f681cd565e53de8354d0cb3af1c891ac22f48c5a04f439249f28b507a71032e',
     x86_64: '909afd8d446bcbe451f1df437b74d7faebb5281009bc8cb1bb3be0e9d9a7d48d'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'opencl_headers' => :build

  cmake_options '-DOPENCL_ICD_LOADER_BUILD_TESTING=ON'

  run_tests
end
