{ lib
, buildPythonPackage
, fetchFromGitHub
, migen
, litex
}:

buildPythonPackage rec {
  pname = "litex-boards";
  version = "2015.12";
  format = "setuptools";

  src = fetchFromGitHub {
    owner = "litex-hub";
    repo = "litex-boards";
    rev = version;
    hash = "";
  };

  # VexRiscV CPU is needed.
  nativeCheckInputs = [ migen litex ];

  pythonImportsCheck = [ "litex_boards" ];

  doCheck = false;
}
