echo "Copying Zed Config..."

mkdir -p ~/.config/zed
rsync \
    -avh \
    --exclude "install.sh" \
    ./ ~/.config/zed/

echo "Copied Zed Config."
