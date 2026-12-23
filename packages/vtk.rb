require 'buildsystems/cmake'

class Vtk < CMake
  description 'VTK is an open-source software system for image processing, 3D graphics, volume rendering and visualization.'
  homepage 'https://vtk.org/'
  version '9.7.3'
  license 'BSD-3'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://gitlab.kitware.com/vtk/vtk.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'acccca3896d28dd22dfe91924948da88446ad3916a3eece887ef680660b0f89d',
     armv7l: 'acccca3896d28dd22dfe91924948da88446ad3916a3eece887ef680660b0f89d',
     x86_64: '6926cb3f29a6db7168254b60edcfeda035baa1a0d70dbbe2295b138672380269'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libx11' => :build
end
