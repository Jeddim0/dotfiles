{ config, pkgs, ... }:

{
	home.username = "emma";
	home.homeDirectory = "/home/emma";
	home.stateVersion = "24.11";

	programs.bash = {
		enable = true;
		shellAliases = {
			btw = "echo i use nixos btw";
			nrs = "sudo nixos-rebuild switch";
		};

		initExtra = ''
			export PS1='\[\e[31;1m\]\u:\w\$ \[\e[0m\]'
		'';
	};

	programs.vim = {
		enable=true;
		settings = {
			number = true;
			relativenumber = true;
			tabstop = 2;
		};
		extraConfig = ''
			set autoindent
			inoremap jj <Esc>
			colorscheme retrobox
		'';
	};

	home.file.".config/alacritty".source = /home/emma/home-manager-dotfiles/alacritty;
	home.file.".config/ghostty".source = /home/emma/home-manager-dotfiles/ghostty;
	home.file.".config/btop".source = /home/emma/home-manager-dotfiles/btop;
	home.file.".config/fastfetch".source = /home/emma/home-manager-dotfiles/fastfetch;
	home.file.".config/pcmanfm-qt".source = /home/emma/home-manager-dotfiles/pcmanfm-qt;
	home.file.".config/mozilla/firefox/k6yqmtlm.default/chrome/".source = /home/emma/home-manager-dotfiles/chrome;

	home.packages = with pkgs; [
		bat
	];
}
