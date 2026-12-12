require 'buildsystems/python'

class Bleachbit < Python
  description 'Bleachbit provides a means to clean your system and free disk space.'
  homepage 'https://www.bleachbit.org/'
  version "6.0.7-#{CREW_PY_VER}"
  license 'GPL-3'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/bleachbit/bleachbit.git'
  git_hashtag "v#{version.split('-')[0]}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7b46bf22fdb83cc0ba6e4115367a114f19a7366dee062bdba54ff4ca68a5cdcc',
     armv7l: '7b46bf22fdb83cc0ba6e4115367a114f19a7366dee062bdba54ff4ca68a5cdcc',
     x86_64: 'b21fbb2534ef098886c6414773eef3d866b248e407004099b58e589c0ffee00e'
  })

  depends_on 'gtk3' => :build
  depends_on 'py3_chardet' => :build
  depends_on 'py3_mock' => :build
  depends_on 'py3_psutil' => :build
  depends_on 'py3_pygobject' => :build
  depends_on 'py3_requests' => :build
  depends_on 'py3_standard_pkg_resources' => :build
  depends_on 'python3' => :logical
  depends_on 'python3', '>= 3.15.0'

  python_install_extras do
    # This deletes windows-specific files.
    system 'make', 'delete_windows_files'
    system 'make', "prefix=#{CREW_PREFIX}", "DESTDIR=#{CREW_DEST_DIR}", 'install'
    # Fix Error in chown() under chownself().
    system "sed -i '326,328d' #{CREW_DEST_PREFIX}/lib/python#{CREW_PY_VER.split('y')[1]}/site-packages/bleachbit/General.py"
  end
end
