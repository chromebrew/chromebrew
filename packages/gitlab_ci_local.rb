require 'package'

class Gitlab_ci_local < Package
  description 'Tired of pushing to test your .gitlab-ci.yml?'
  homepage 'https://github.com/firecow/gitlab-ci-local'
  version '4.78.0'
  license 'MIT'
  compatibility 'x86_64'
  source_url "https://github.com/firecow/gitlab-ci-local/releases/download/#{version}/gitlab-ci-local-linux-amd64.tar.gz"
  source_sha256 '4b024dd04657a2805a44d802b0288da0020d0bbad655123d3f38d7b568b87369'

  no_compile_needed

  def self.install
    FileUtils.install 'gitlab-ci-local', "#{CREW_DEST_PREFIX}/bin/gitlab-ci-local", mode: 0o755
  end

  def self.postinstall
    ExitMessage.add "\nType 'gitlab-ci-local --help' to get started.\n"
  end

  def self.postremove
    Package.agree_to_remove("#{HOME}/.config/gitlab")
  end
end
