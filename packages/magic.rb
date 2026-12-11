require 'buildsystems/autotools'

class Magic < Autotools
  description 'Magic is a venerable VLSI layout tool'
  homepage 'http://opencircuitdesign.com/magic/'
  version '8.3.713'
  license 'HPND-UC-export-US'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/RTimothyEdwards/magic.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '94d096d8df416c8840f3aa9550ff4bc1671c1a76647d8ff70e97a6278a424d49',
     armv7l: '94d096d8df416c8840f3aa9550ff4bc1671c1a76647d8ff70e97a6278a424d49',
     x86_64: '293e18f13047c8fc57fec64f57ddb2503b276ccb58cca86531d4395a8be4f0a1'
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
