# Adapted from Arch Linux proot PKGBUILD at:
# https://aur.archlinux.org/cgit/aur.git/plain/PKGBUILD?h=proot

require 'package'

class Proot < Package
  description 'Termux Proot: chroot, mount --bind, and binfmt_misc without privilege/setup for Linux'
  homepage 'https://github.com/termux/proot'
  version '5.5.0'
  license 'GPL-2.0-only'
  compatibility 'all'
  source_url 'https://github.com/proot-me/proot.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'd8ff8a00114cb228c6f6d31b7b03b1af56fbcf2a497f3075e22a6066c2a5bb7f',
     armv7l: 'd8ff8a00114cb228c6f6d31b7b03b1af56fbcf2a497f3075e22a6066c2a5bb7f',
       i686: '49e50a4d264aa390ab2772cf015884b01740a42daf3b9726a151e95c2eb96bac',
     x86_64: '5352b97ce705db2e4683cbd3c1afd8f87633a0cb140acf46584dd57365486f16'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'libarchive' => :executable
  depends_on 'libxslt' => :build
  depends_on 'py3_docutils' => :build
  depends_on 'talloc' => :executable
  depends_on 'uthash' => :library

  def self.patch
    patches = [
      [
        # fix(execve): match ArrayOfXPointers callback function pointer types.
        'https://patch-diff.githubusercontent.com/raw/proot-me/proot/pull/455.diff',
        '94bc807077b05c9690a96c9a6e4a3f853a34ce50bee104a14565f4eb1bd6f05e'
      ],
      [
        # path/temp.c: replace get_current_dir_name() with getcwd(NULL, 0).
        'https://patch-diff.githubusercontent.com/raw/proot-me/proot/pull/457.diff',
        '24d6db7f0c7e571cf28012eb7261634ffc330ef429d82283f5a6ae8107438d30'
      ],
      [
        # fix(heap): resize the emulated heap page-wise, like the kernel.
        'https://patch-diff.githubusercontent.com/raw/proot-me/proot/pull/460.diff',
        '651779715281de5ea165f5713217bbf84e91a88815323fe9b4312f78be936459'
      ],
      [
        # fix(seccomp): enable PTRACE_CONT mode only after observing PTRACE_EVENT_SECCOMP.
        'https://patch-diff.githubusercontent.com/raw/proot-me/proot/pull/462.diff',
        '9109ac1a907fa75f3d5aca1dc3e40c209576265364a55cca8ee710218afbbe81'
      ],
      [
        # Fix mold: error: loader/loader.o: .text: address out of range of .eh_frame_hdr.
        'https://patch-diff.githubusercontent.com/raw/proot-me/proot/pull/463.diff',
        'c366fa57916610ff9a23037c65b944658b84ee3076e39ca205f86a6425c4d325'
      ]
    ]
    ConvenienceFunctions.patch(patches) if version.eql?('5.5.0')
  end

  def self.build
    system 'make -C src proot care'
    system 'make -f GNUmakefile -C doc'
  end

  def self.check
    # system 'make -C test'
  end

  def self.install
    FileUtils.install 'src/care', "#{CREW_DEST_PREFIX}/bin/care", mode: 0o755
    FileUtils.install 'src/proot', "#{CREW_DEST_PREFIX}/bin/proot", mode: 0o755
    FileUtils.install 'doc/proot/man.1', "#{CREW_DEST_MAN_PREFIX}/man1/proot.1", mode: 0o644
  end
end
