# Adapted from Arch Linux python-rpds-py PKGBUILD at:
# https://gitlab.archlinux.org/archlinux/packaging/packages/python-rpds-py/-/blob/main/PKGBUILD?ref_type=heads

require 'buildsystems/pip'

class Py3_rpds_py < Pip
  description 'Python bindings to the Rust rpds crate for persistent data structures'
  homepage 'https://github.com/crate-py/rpds'
  version '2026.12.2'
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '045a2b1e2f2c8bd99699223bb299c915c94f285f2401ec20856be0ee58bbda14',
     armv7l: '045a2b1e2f2c8bd99699223bb299c915c94f285f2401ec20856be0ee58bbda14',
       i686: 'f767dbd08b11efdbe602412f79740f5d92a1f49fcf756f22aee63846a3cbd9bd',
     x86_64: 'c7ce7c3a58a810515b8f5c32426168c149b2a8078fc5e37420b5eae31d7e7394'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical
  depends_on 'rust' => :build

  no_source_build
end
