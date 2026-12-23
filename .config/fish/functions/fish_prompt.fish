function fish_prompt
    # --dir-length 0 shows the full path (fish shortens dirs by default)
    printf '%s@%s:%s%s%s$ ' \
        $USER (prompt_hostname) \
        (set_color cyan) (prompt_pwd --dir-length 0) (set_color normal)
end

