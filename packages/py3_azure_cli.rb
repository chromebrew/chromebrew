require 'buildsystems/pip'

class Py3_azure_cli < Pip
  description 'Next generation multi-platform command line experience for Azure.'
  homepage 'https://pypi.org/project/azure-cli/'
  version "2.94.1-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '9ad33806a9e630b38d8f12b470b7b0c42101b1adf35295756aab3309ac2d4320',
     armv7l: '9ad33806a9e630b38d8f12b470b7b0c42101b1adf35295756aab3309ac2d4320',
       i686: 'f02acbb6f4e49956e531a04cb8b5cb3b0457f9012777c10ecc44184207ae2db4',
     x86_64: '65d3d58b1be7f6e7843725d5696559d00778cfc76d7627f449a39cd5325f75c9'
  })

  depends_on 'py3_bcrypt'
  depends_on 'py3_cryptography'
  depends_on 'py3_pynacl'
  depends_on 'python3' => :logical
  depends_on 'rust' => :build

  no_source_build
  print_source_bashrc

  pip_install_extras do
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/etc/bash.d/"
    @azureenv = <<~AZUREEOF
      # Microsoft Azure CLI bash completion
      source #{CREW_PREFIX}/bin/az.completion.sh
    AZUREEOF
    File.write("#{CREW_DEST_PREFIX}/etc/bash.d/az", @azureenv)
  end
end
