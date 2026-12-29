require 'buildsystems/autotools'

class Magic < Autotools
  description 'Magic is a venerable VLSI layout tool'
  homepage 'http://opencircuitdesign.com/magic/'
  version '8.3.722'
  license 'HPND-UC-export-US'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/RTimothyEdwards/magic.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b0f057c26eb54005b087457990fbea530470f8610ad4de3bf5235f02e0fab9d0',
     armv7l: 'b0f057c26eb54005b087457990fbea530470f8610ad4de3bf5235f02e0fab9d0',
     x86_64: '7e16bfb2ba44499235fa850f7187257157facd6c9603d865774e338321bbb029'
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
