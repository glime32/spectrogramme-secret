{ lib, stdenv, fetchurl }:

stdenv.mkDerivation rec {
  pname = "spectrogramme-secret";
  version = "1.0.1";

  src = fetchurl {
    url = "https://github.com/glime32/spectrogramme-secret/archive/refs/tags/v${version}.tar.gz";
    hash = "sha256-p0EnInWWdUBtpLAnpMYYxlFegEeYkRNBl7kAy5Rkgt0=";
  };

  makeFlags = [ "PREFIX=$(out)" "CC=${stdenv.cc.targetPrefix}cc" ];

  meta = {
    description = "Hide a picture or a text in the spectrogram of a sound, and bring it back";
    homepage = "https://github.com/glime32/spectrogramme-secret";
    license = lib.licenses.mit;
    mainProgram = "spectro";
    platforms = lib.platforms.unix;
  };
}
