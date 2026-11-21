#!/usr/bin/env bash

# Skill Definition for https://www.skills.sh/
#
# Individual Skills can be installed with:
# ```bash
# skills add <repo> -y -g --copy --skill=<skillname>
# ```
# Skills are defined in the `skills` map below, keyed by repository. When
# `installAllSkills` is `true` all skills are installed. If not provided or when
# `false`, only the skills provided in the `skills` array are installed with the
# `--skill` option.
#
# Skills:
# - https://www.skills.sh/mattpocock/skills
# - https://www.skills.sh/cloudflare/security-audit-skill
# - https://www.skills.sh/aws/agent-toolkit-for-aws
skills=$(cat <<'EOF'
{
    "skills": {
        "mattpocock/skills": {
            "installAllSkills": true,
            "skills": []
        },
        "cloudflare/security-audit-skill": {
            "installAllSkills": false,
            "skills": [
                "security-audit"
            ]
        }
    }
}
EOF
)

# Install Skills CLI
echo "Installing Skills CLI and Skills..."
npm install -g skills
echo "Installed Skills Version $(skills -v)."

# Install Skills
install_skills() {
    local json="$1"

    if ! command -v jq >/dev/null 2>&1; then
        echo "Error: jq is required to parse the skills definition." >&2
        return 1
    fi

    if ! jq empty >/dev/null 2>&1 <<<"$json"; then
        echo "Error: the skills definition is not valid JSON." >&2
        return 1
    fi

    # Read the repositories into an array first. Commands run inside a
    # `while read` loop inherit the loop's stdin, so the CLI could otherwise
    # consume the remaining jq output and stop the loop early.
    local entry repo install_all skill
    local -a entries repo_skills
    mapfile -t entries < <(jq -c '.skills | to_entries[]' <<<"$json")

    for entry in "${entries[@]}"; do
        repo=$(jq -r '.key' <<<"$entry")
        install_all=$(jq -r '.value.installAllSkills // false' <<<"$entry")

        if [[ "$install_all" == "true" ]]; then
            echo "Installing all skills from \"$repo\"..."
           DISABLE_TELEMETRY=1 skills add "$repo" -y -g --copy </dev/null
        else
            mapfile -t repo_skills < <(jq -r '.value.skills[]?' <<<"$entry")
            for skill in "${repo_skills[@]}"; do
                [[ -z "$skill" ]] && continue
                echo "Installing skill \"$skill\" from \"$repo\"..."
                DISABLE_TELEMETRY=1 skills add "$repo" -y -g --copy --skill="$skill" </dev/null
            done
        fi
    done
}

install_skills "$skills"
