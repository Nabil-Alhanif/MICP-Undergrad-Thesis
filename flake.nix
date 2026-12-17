{
	description = "Python environment for the thesis and SeaSlides tooling";

	inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

	outputs =
		{ nixpkgs, ... }:
		let
			system = "x86_64-linux";

			pkgs = nixpkgs.legacyPackages.${system};

			py = pkgs.python313Packages;
			py3 = pkgs.python3Packages;
			typ2pptx = py.buildPythonPackage {
				pname = "typ2pptx";
				version = "0.2.3";
				format = "pyproject";
				src = py.fetchPypi {
					pname = "typ2pptx";
					version = "0.2.3";
					hash = "sha256-zqCoyHsUV56UoB3Ebjo5q7Fgv1O1hwkTEggkhwLajgc=";
				};
				build-system = [
					py.setuptools
					py.wheel
				];
				dependencies = with py; [
					cssselect
					lxml
					pillow
					python-pptx
					typst
				];
			};
			pydoeFromGitHub = py3.buildPythonPackage {
				pname = "pydoe";
				version = "1.8.0";
				format = "pyproject";
				src = pkgs.fetchFromGitHub {
					owner = "pydoe";
					repo = "pydoe";
					rev = "64a7cf185b4678d630419dabfd435f165943c973";
					hash = "sha256-mgc+qTzUXZaJVv8F8GEicBO0XIbphubmGAHf2Sjx7K8=";
				};
				build-system = with py3; [
					hatchling
					hatch-vcs
				];
				dependencies = with py3; [
					numpy
					scipy
				];
				SETUPTOOLS_SCM_PRETEND_VERSION_FOR_PYDOE = "1.8.0";
				pythonImportsCheck = [ "pydoe" ];
			};

			# Define the python environment
			pythonEnv = pkgs.python3.withPackages (
				pypkgs: with pypkgs; [
					xlrd
					numpy
					pandas
					scipy
					scikit-learn
					matplotlib
					ipykernel
					typst
					pymupdf
					aiohttp
					python-pptx
					mammoth
					markdownify
					ebooklib
					nbconvert
					pydoeFromGitHub
					openpyxl
					requests
					beautifulsoup4
					curl-cffi
					pillow
					numpy
					opencv4
					pandas
					matplotlib
					edge-tts
					ipykernel
					jupyterlab

				]
			);

			kernelName = "CHBE_49X_Kernel";

		in
		{
			devShells.${system}.default = pkgs.mkShell {
				buildInputs = [
					pythonEnv
					typ2pptx
				];

				shellHook =
				/*nixfmt:disable*/
				''
					echo "--- VS Code & Jupyter Integration ---"

					# 1. Create a symlink to the python executable in the local directory
					# This helps VS Code's "Select Interpreter" find the Nix store path easily.
					ln -sf ${pythonEnv}/bin/python ./python_dev_executable

					# 2. Register the Kernel for Jupyter/VS Code Notebooks
					${pythonEnv}/bin/python -m ipykernel install \
					  --user \
					  --name="${kernelName}" \
					  --display-name="Python (Nix: CHBE 49X)"

					echo "Setup Complete:"
					echo "- Python Path for VS Code: $(pwd)/python_dev_executable"
					echo "- Jupyter Kernel: ${kernelName}"
				'';
				/*nixfmt:enable*/
			};

		};
}
