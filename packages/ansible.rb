require 'buildsystems/pip'

class Ansible < Pip
  description 'Ansible is a radically simple IT automation engine that automates cloud provisioning, configuration management, application deployment, intra-service orchestration, and many other IT needs.'
  homepage 'https://www.ansible.com/'
  version "15.1.0-#{CREW_PY_VER}"
  license 'GPL-3'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b6c609ef39a2bdab7ea67c871ad338caed72d6d2161619d584370308329b3724',
     armv7l: 'b6c609ef39a2bdab7ea67c871ad338caed72d6d2161619d584370308329b3724',
       i686: '6878c2601a3427e146faaf4b5ae3d3b399e88e6e7a0466b73889bd555683d098',
     x86_64: 'f04f8a5ad0f926648f4fe2143f595d29ed847c2109e57c99b61ea794a711319e'
  })

  depends_on 'py3_cryptography'
  depends_on 'py3_jinja2'
  depends_on 'py3_packaging'
  depends_on 'py3_pyyaml'
  depends_on 'python3' => :logical
  depends_on 'xdg_base'

  no_source_build

  def self.postremove
    Package.agree_to_remove("#{HOME}/.ansible")
  end
end
