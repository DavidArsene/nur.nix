{
  lib,
  stdenv,
  fetchFromGitHub,
  pkg-config,
  openssl,
  libusb1,
  libplist,
  libssh2,
  libusbmuxd,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "tr4mpass";
  version = "0-unstable-2026-09-19";
  __structuredAttrs = true;
  strictDeps = true;

  src = fetchFromGitHub {
    owner = "tr4m0ryp";
    repo = "tr4mpass";
    rev = "67cf5a465431032c847f228820e0603b58960ff5";
    hash = "sha256-bgUzyRJ1cX0oU26crF/k3fX8P+0LUtM2TW1gsoCyQ18=";
  };

  nativeBuildInputs = [ pkg-config ];
  build-inputs = [
    openssl
    libplist
    libssh2
    libusb1.dev
    libusbmuxd
  ];

  meta = {
    description = "Free, open-source iCloud activation lock bypass tool. Remove iCloud lock from iPhone 5s through iPhone 15 Pro (iOS 12-26.1). Fully offline -- no servers, no payments. Supports checkm8 (A5-A11) and session activation (A12";
    homepage = "https://github.com/tr4m0ryp/tr4mpass";
    license = lib.licenses.unfree; # FIXME: nix-init did not find a license
    maintainers = with lib.maintainers; [ ];
    mainProgram = "tr4mpass";
    platforms = lib.platforms.all;
  };
})
