{ lib
, buildPythonPackage
, fetchFromGitHub
, migen
, litex
}:

buildPythonPackage rec {
  pname = "litesdcard";
  version = "2025.12";
  format = "setuptools";

  src = fetchFromGitHub {
    owner = "enjoy-digital";
    repo = "litesdcard";
    rev = version;
    hash = "sha256-ELIvG3sX2BQPLRuQx2LJYqnv0EYO102YoHbd0w9t+i8=";
  };

  # VexRiscV CPU is needed.
  nativeCheckInputs = [ migen litex ];

  pythonImportsCheck = [ "litesdcard" ];
}
