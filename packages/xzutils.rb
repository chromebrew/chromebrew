require 'buildsystems/cmake'

class Xzutils < CMake
  description 'XZ Utils is free general-purpose data compression software with a high compression ratio.'
  homepage 'https://tukaani.org/xz/'
  version '5.8.5'
  license 'GPL-3'
  compatibility 'all'
  source_url 'https://github.com/tukaani-project/xz.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '1f59369e83b4643456694c7f52982e56493fffbfe34c951fa0d4f2ed671ac376',
     armv7l: '1f59369e83b4643456694c7f52982e56493fffbfe34c951fa0d4f2ed671ac376',
       i686: '9e61326f421428bb01675a0e9d70f21170a3cab4ba5a7e60b3f7127352140537',
     x86_64: '6287303fe26397b8b4229bf62456dd06964df6cbacd5a265009f4263f011602f'
  })

  binary_sha256({
    aarch64: '1f59369e83b4643456694c7f52982e56493fffbfe34c951fa0d4f2ed671ac376',
     armv7l: '1f59369e83b4643456694c7f52982e56493fffbfe34c951fa0d4f2ed671ac376',
       i686: '9e61326f421428bb01675a0e9d70f21170a3cab4ba5a7e60b3f7127352140537',
     x86_64: '6287303fe26397b8b4229bf62456dd06964df6cbacd5a265009f4263f011602f'
  })

  binary_sha256({
    aarch64: '1f59369e83b4643456694c7f52982e56493fffbfe34c951fa0d4f2ed671ac376',
     armv7l: '1f59369e83b4643456694c7f52982e56493fffbfe34c951fa0d4f2ed671ac376',
       i686: '9e61326f421428bb01675a0e9d70f21170a3cab4ba5a7e60b3f7127352140537',
     x86_64: '6287303fe26397b8b4229bf62456dd06964df6cbacd5a265009f4263f011602f'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library

  cmake_options '-DBUILD_SHARED_LIBS=ON'

  cmake_install_extras do
    # Imagemagick & Graphicsmagick want a libtool file.
    ConvenienceFunctions.libtoolize('lzma', 'xzutils', install_dest: true)
  end
end
