# ------------------------- DATA (--date / -d) ------------------------
make_date() {
    date +"%Y-%m-%d"
}}
# ------------------------- LOGI (--logs / -l) ------------------------
make_logs() {
    local count="${1:-100}"
    for ((x = 1; x <= count; x++)); do
        local f="log${x}.txt"
        {
            echo "Nazwa pliku: $f"
            echo "Utworzony przez skrypt: $SCRIPT_NAME"
            echo "Data utworzenia: $(date +"%Y-%m-%d %H:%M:%S")"
        } > "$f"
    done
    echo "Utworzono $count plikow log*.txt"
}
