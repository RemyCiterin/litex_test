{ lib
, buildPythonPackage
, fetchFromGitHub
, migen
, litex
}:

buildPythonPackage rec {
  pname = "litedram";
  version = "2025.12";
  format = "setuptools";

  src = fetchFromGitHub {
    owner = "enjoy-digital";
    repo = "litedram";
    rev = version;
    hash = "sha256-aN1QPR/5rg9kTmtTtvXDfbYCPd7mzH4SLXxzdnktR0A=";
  };

  # VexRiscV CPU is needed.
  nativeCheckInputs = [ migen litex ];

  pythonImportsCheck = [ "litedram" ];

  doCheck = false;
}
