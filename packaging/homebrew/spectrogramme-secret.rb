class SpectrogrammeSecret < Formula
  desc "Hide a picture or a text in the spectrogram of a sound, and bring it back"
  homepage "https://github.com/glime32/spectrogramme-secret"
  url "https://github.com/glime32/spectrogramme-secret/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "a7412722759675406da4b027a4c618c6515e80479891134197b900cb946482dd"
  license "MIT"

  def install
    system "make", "CC=#{ENV.cc}"
    bin.install "spectro"
  end

  test do
    system bin/"spectro", "cacher", "-t", "OK", "-o", testpath/"ok.wav"
    assert_path_exists testpath/"ok.wav"
  end
end
