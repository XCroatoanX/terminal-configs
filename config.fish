# Run only in interactive sessions
if status is-interactive
    # Commands for interactive shells go here
end

# macOS-style prompt: "username@hostname ~ %"
function fish_prompt
    set_color normal
    echo -n (whoami)" "(prompt_pwd)" % "
end

# Abbreviations (aka aliases)
# Template: abbr -a -- your_abbreviation 'original command'
abbr -a -- tf 'terraform'
abbr -a -- kube 'kubectl'
abbr -a -- install 'sudo apt-get install'
abbr -a -- update 'sudo apt update && sudo apt upgrade -y && brew update && brew upgrade'
abbr -a -- fullupdate 'sudo apt update && sudo apt full-upgrade -y && sudo apt autoremove -y'
abbr -a -- sysinfo 'neofetch'

# opencode
fish_add_path /home/arst/.opencode/bin

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv fish)"

abbr -a -- lg 'lazygit'

if status is-interactive
    # Terraform Abbreviations
    abbr -a tfi terraform init
    abbr -a tfp terraform plan
    abbr -a tfa terraform apply
    abbr -a tfd terraform destroy
    abbr -a tfv terraform validate
end

abbr -a -- c 'clear'

kubectl completion fish | source

if status is-interactive
    # Check if the actual fisher file exists on disk
    if not test -f ~/.config/fish/functions/fisher.fish
        echo "Fisher not found. Bootstrapping..."
        
        # Ensure the functions directory exists
        mkdir -p ~/.config/fish/functions
        
        # Download fisher directly to the functions folder so it persists
        curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish -o ~/.config/fish/functions/fisher.fish
        
        # Explicitly install the plugin
        fisher install danhper/fish-ssh-agent
    end
end
