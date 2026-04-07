{ pkgs, ... }: {
  # Usando o canal mais recente que o Firebase Studio aceita
  channel = "stable-24.11"; 
  
  packages = [
    pkgs.nodejs_22 
    pkgs.firebase-tools
    pkgs.git
    pkgs.python3
  ];
  
  env = {};
  
  idx = {
    extensions = [
      "esbenp.prettier-vscode@10.1.0"
      "ritwickdey.LiveServer"
      "formulahendry.auto-rename-tag"
      "dsznajder.es7-react-js-snippets"
    ];
    
    previews = {
      enable = true;
      previews = {
        web = {
          # Mantendo o comando simples em Python para o seu HTML
          command = ["python3" "-m" "http.server" "$PORT" "--bind" "0.0.0.0"];
          manager = "web";
        };
      };
    };
  };
}