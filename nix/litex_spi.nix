{ lib
, buildPythonPackage
, fetchFromGitHub
, migen
, litex
}:

buildPythonPackage rec {
  pname = "litespi";
  version = "2025.12";
  format = "setuptools";

  src = fetchFromGitHub {
    owner = "litex-hub";
    repo = "litespi";
    rev = version;
    hash = "sha256-qh4ehg+cTyWCQAOaa6YMV3ItYtc7UINnERS2puhd11Q=";
  };

  propagatedBuildInputs = [ migen litex ];

  pythonImportsCheck = [ "litespi" ];

  doCheck = false;
}
