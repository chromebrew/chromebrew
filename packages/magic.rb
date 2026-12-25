require 'buildsystems/autotools'

class Magic < Autotools
  description 'Magic is a venerable VLSI layout tool'
  homepage 'http://opencircuitdesign.com/magic/'
  version '8.3.720'
  license 'HPND-UC-export-US'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/RTimothyEdwards/magic.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e51aa5f5362f9c2ca6f4eea96eca4ff83962854710306f3ab16b85a93b1c1832',
     armv7l: 'e51aa5f5362f9c2ca6f4eea96eca4ff83962854710306f3ab16b85a93b1c1832',
     x86_64: '78bc3dbbeeef91e17515ec1a908f69d157a5659140ac4b6238cf6eab017a0224'
  })

  depends_on 'cairo' => :executable
  depends_on 'fontconfig' => :build
  depends_on 'freetype' => :build
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'harfbuzz' => :build
  depends_on 'libglu' => :executable
  depends_on 'libglvnd' => :executable
  depends_on 'libx11' => :executable
  depends_on 'libxext' => :executable
  depends_on 'mesa' => :build
  depends_on 'readline' => :executable
  depends_on 'tcl' => :build
  depends_on 'tk' => :build
  depends_on 'zlib' => :executable

  tcl_ver = `grep version #{CREW_PACKAGES_PATH}/tcl.rb | head -1 | cut -d\\' -f2 | cut -d. -f1,2`.chomp
  autotools_configure_options " \
    --with-tcl=#{CREW_PREFIX}/include/tcl#{tcl_ver} \
    --with-tk=#{CREW_PREFIX}/include \
    --with-opengl"

  autotools_install_extras do
    FileUtils.mv "#{CREW_DEST_PREFIX}/lib", CREW_DEST_LIB_PREFIX if ARCH.eql?('x86_64')
  end
end
