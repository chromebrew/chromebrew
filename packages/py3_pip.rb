require 'buildsystems/python'

class Py3_pip < Python
  description 'Pip is the python package manager from the Python Packaging Authority.'
  homepage 'https://pip.pypa.io/'
  version "26.3.1-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/pypa/pip.git'
  git_hashtag version.split('-').first
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'ff0812b61bf927405a596b5ceb20bb14606b123454511a2b8f09a65f8a5907b7',
     armv7l: 'ff0812b61bf927405a596b5ceb20bb14606b123454511a2b8f09a65f8a5907b7',
       i686: 'bbba2b89c7a2e35cf4a0ad838f22f4ba5dbc59d8b125631d532fe00bc0828c01',
     x86_64: 'df7a0726cf68e6ce16c17f8c713b9f199bdee1c987877fde3ecc3b905ab9178e'
  })

  depends_on 'python3' => :logical
  conflicts_ok

  def self.patch
    patches = [
      # Fix flit 4 incompatibility.
      ['https://github.com/pypa/pip/pull/14254.patch', '16e9179bff87a1cbefcb5f8e95a6a809327c2ac4af749f8caab367b5e8203e2f']
    ]
    ConvenienceFunctions.patch(patches) if version == "26.2.2-#{CREW_PY_VER}"
  end

  def self.postinstall
    puts 'Updating pip package...'.lightblue
    system 'PIP_DISABLE_PIP_VERSION_CHECK=1 python3 -m pip install --upgrade --force-reinstall pip', exception: false
  end
end
