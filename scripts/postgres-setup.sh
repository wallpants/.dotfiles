source ~/.dotfiles/scripts/utils.sh

# pg_dump/pg_restore/psql for dulmaster's backup + restore scripts. major pinned to the
# server's (pgvector/pgvector:pg16): a newer pg_dump can write dumps a 16 server won't restore

# PGDG repo, since older ubuntu releases don't ship the 16 client. postgresql-client-common's
# wrappers put the commands in /usr/bin
install_postgres_client_ubuntu() {
  if ! dpkg -s postgresql-client-16 &>/dev/null; then
    echo "postgresql-client-16 is not installed. Installing..."
    sudo apt install postgresql-common -y
    sudo /usr/share/postgresql-common/pgdg/apt.postgresql.org.sh -y
    sudo apt install postgresql-client-16 -y
  fi
}

# keg-only, PATH set in mac.zsh
eval_if_os "macos" "brew list postgresql@16 &>/dev/null || brew install postgresql@16"
eval_if_os "ubuntu" "install_postgres_client_ubuntu"
