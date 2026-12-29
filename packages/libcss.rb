require 'package'

class Libcss < Package
  description 'CSS parser and selection engine, written in C'
  homepage 'https://www.netsurf-browser.org'
  version '0.9.3'
  license 'MIT'
  compatibility 'all'
  source_url "https://download.netsurf-browser.org/libs/releases/libcss-#{version}-src.tar.gz"
  source_sha256 '47f89bd089f67ff81d9c8d19ea1d45071b767f4f364fdfff6e25fd9d1e39e6f7'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3607ceac4a73baff025f27253783db5736dd02874a2121728e889774d502bc85',
     armv7l: '3607ceac4a73baff025f27253783db5736dd02874a2121728e889774d502bc85',
       i686: 'e4bb8dcfaba02c0a6ac57ddc1484d9878c19b95e4bf846c3ebd2bc5c8cf7356d',
     x86_64: 'f270fb6dc0ed39b8d1b6a8c4c8896665b9e66ca87a27d796638ea9484569fdae'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libparserutils' => :library
  depends_on 'libwapcaplet' => :library
  depends_on 'netsurf_buildsystem' => :build

  @env = {
    'PREFIX' => CREW_PREFIX,
    'LIBDIR' => "lib#{CREW_LIB_SUFFIX}",
    'DESTDIR' => CREW_DEST_DIR,
    'COMPONENT_TYPE' => 'lib-shared'
  }

  def self.patch
    # Fix error: ‘calloc’ sizes specified with ‘sizeof’ in the earlier argument and not in the later argument.
    system "sed -i 's/sizeof(css_computed_style), 1/1, sizeof(css_computed_style)/' src/select/computed.c"
    system "sed -i 's/sizeof(struct css_node_data), 1/1, sizeof(struct css_node_data)/' src/select/select.c"
    system "sed -i 's/sizeof(css_select_ctx), 1/1, sizeof(css_select_ctx)/' src/select/select.c"
    system "sed -i 's/sizeof(css_bloom), CSS_BLOOM_SIZE/CSS_BLOOM_SIZE, sizeof(css_bloom)/' src/select/select.c"
  end

  def self.build
    system @env, 'make'
  end

  def self.install
    system @env, 'make install'
  end
end
