require 'buildsystems/cmake'

class Openvr < CMake
  description 'OpenVR is an API and runtime that allows access to VR hardware from multiple vendors without requiring that applications have specific knowledge of the hardware they are targeting.'
  homepage 'https://github.com/ValveSoftware/openvr'
  version '2.18.4'
  license 'BSD-3'
  compatibility 'all'
  source_url 'https://github.com/ValveSoftware/openvr.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'dac8b0c9767a78c5d4ed633b93e07416c5dfeb487206dc3314330f2c15f54dca',
     armv7l: 'dac8b0c9767a78c5d4ed633b93e07416c5dfeb487206dc3314330f2c15f54dca',
       i686: '55432dd381b3b5e95d2207e4605665a6109237deb05d044cface32d951095a7a',
     x86_64: '055a8daab001123224cada470300bbfa2a90098542819306e3896a87d686d492'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library

  cmake_options '-DBUILD_SHARED=ON'

  cmake_install_extras do
    FileUtils.mv "#{CREW_DEST_PREFIX}/lib", CREW_DEST_LIB_PREFIX if ARCH.eql?('x86_64')
  end
end
