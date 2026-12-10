require 'buildsystems/pip'

class Py3_oci < Pip
  description 'Oracle Cloud Infrastructure Python SDK'
  homepage 'https://oracle-cloud-infrastructure-python-sdk.readthedocs.io/'
  version "2.194.0-#{CREW_PY_VER}"
  license 'UPL-1.0 or Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '335204f4b7490c2e74e8d7c365f56192bd5d90684de55539b5a0c945c5ca16ad',
     armv7l: '335204f4b7490c2e74e8d7c365f56192bd5d90684de55539b5a0c945c5ca16ad',
       i686: '8e496a36223e6ed11cdeada9b90f694b57a0b49432fb67b6a718c26a495961b3',
     x86_64: 'b6245f6b08a4b67dc1639c15faea8fc0618ecc80176bc8d2a17b905bc51f0cbd'
  })

  depends_on 'py3_certifi'
  depends_on 'py3_configparser'
  depends_on 'py3_cryptography'
  depends_on 'py3_pyopenssl'
  depends_on 'py3_python_dateutil'
  depends_on 'py3_pytz'
  depends_on 'python3' => :logical
  depends_on 'rust' => :build

  no_source_build
end
