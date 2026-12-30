require 'buildsystems/cmake'

class Doxygen < CMake
  description 'Doxygen is the de facto standard tool for generating documentation from annotated C++ sources, but it also supports other popular programming languages such as C, Objective-C, C#, PHP, Java, Python, IDL (Corba, Microsoft, and UNO/OpenOffice flavors), Fortran, VHDL, Tcl, and to some extent D.'
  homepage 'https://www.doxygen.nl/'
  version '1.19.0'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://github.com/doxygen/doxygen.git'
  git_hashtag "Release_#{version.gsub('.', '_')}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '786e793eaeeb27c0961041a289a9e8e268a5dc902e3c46764b605c5d316cd821',
     armv7l: '786e793eaeeb27c0961041a289a9e8e268a5dc902e3c46764b605c5d316cd821',
       i686: 'fb76d47e64e9e05cbf5baa17e82a79d860073cf77e9c72cc7843ecc8c6cccbc1',
     x86_64: 'b9dccb07c3e287e0d6d6e37177df304a4f4092a72677bfbeff43d89b9f4c2e07'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'python3' => :build
end
