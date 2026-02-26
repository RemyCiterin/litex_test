{ lib
, buildPythonPackage
, fetchFromGitHub
, migen
, litex
}:

buildPythonPackage rec {
  pname = "litescope";
  version = "2025.12";
  format = "setuptools";

  src = fetchFromGitHub {
    owner = "enjoy-digital";
    repo = "litescope";
    rev = version;
    hash = "sha256-bHA7tmQkeNgabqMHeVpGlaplsToWcDaJU+yG3LzcBWU=";
  };

  # VexRiscV CPU is needed.
  nativeCheckInputs = [ migen litex ];

  pythonImportsCheck = [ "litescope" ];

  doCheck = false;
}
