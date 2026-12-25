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
	colorschemes.catppuccin = {
	  enable = true;
	  settings = {
	    flavour = "mocha";
	    };
	  };
	defaultEditor = true;
	opts = {
	  number = true;
	  relativenumber = true;
	  };
	plugins = {
		telescope.enable = true;
		lsp.enable = true;
		vimwiki.enable = true;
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
