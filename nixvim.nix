    let
      nixvim = import (builtins.fetchGit {
        url = "https://github.com/nix-community/nixvim";
      });
     in
     { imports = [nixvim.nixosModules.nixvim];

programs.nixvim = {
	enable = true;
	vimAlias = true;
	viAlias = true;
	colorschemes.everforest.enable = true;
	defaultEditor = true;
	opts = {
	  number = true;
	  relativenumber = true;
	  };
	plugins = {
		telescope.enable = true;
		lsp.enable = true;
	};

	lsp.servers = {
		nil_ls.enable = true;
		nixd.enable = true;
	};

	keymaps = [
		{
		key = "<leader>f";
		mode = "n";
		action = ":Telescope find_files<CR>";
		}
	];
	
     };

}
