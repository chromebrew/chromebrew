require 'package'

class Gitlab_ci_local < Package
  description 'Tired of pushing to test your .gitlab-ci.yml?'
  homepage 'https://github.com/firecow/gitlab-ci-local'
  version '4.79.1'
  license 'MIT'
  compatibility 'x86_64'
  source_url "https://github.com/firecow/gitlab-ci-local/releases/download/#{version}/gitlab-ci-local-linux-amd64.tar.gz"
  source_sha256 'ed61487afc8ff7a4dd1402e9c8fb1735295ae15018404cd89619120cf9188fa2'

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
