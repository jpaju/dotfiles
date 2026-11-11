{
  config,
  lib,
  ...
}:
{
  config = lib.mkIf config.dotfiles.ai.enable {
    programs.opencode.settings = {

      # Explore denies unlisted tools by default, so skill loading needs an explicit opt-in.
      agent.explore.permission.skill = "allow";
      agent.plan.permission.edit = {
        "*" = "deny";
        "~/.opencode/plan/*" = "allow";
      };

      permission = {
        edit = "allow";
        webfetch = "allow";
        websearch = "allow";

        read = {
          "*.jks" = "deny";
          "*.key" = "deny";
          "*.p12" = "deny";
          "*.pem" = "deny";
          "*.pfx" = "deny";
          "*_dsa" = "deny";
          "*_ecdsa" = "deny";
          "*_ed25519" = "deny";
          "*_rsa" = "deny";
        }
        // {
          "~/.config/sops/age/*" = "deny";
          "~/.gradle/gradle.properties" = "deny";
          "~/.gnupg/private-keys-v1.d/*" = "deny";
          "~/.local/share/atuin/*" = "deny";
          "~/.local/share/fish/fish_history" = "deny";
          "~/.sbt/.credentials" = "deny";
          "~/.ssh/id_*" = "deny";
        };

        external_directory = {
          "/nix/store/*" = "allow";
          "/nix/store/?" = "deny";
          "/etc/nix/**" = "deny";
          "~/dotfiles/**" = "allow";
          "~/Dev/**" = "allow";
          "~/Development/**" = "allow";
          "~/work/**" = "allow";
          "~/wolt-scripts/**" = "allow";
          "~/.config/**" = "allow";
          "~/.cache/**" = "allow";
          "~/.cargo/**" = "allow";
          "~/.local/share/opencode/**" = "allow";
          "~/.gradle/caches/**" = "allow";
          "~/.ivy2/cache/**" = "allow";
          "~/.m2/repository/**" = "allow";
          "~/.sbt/boot/**" = "allow";
          "~/.sbt/1.0/plugins/**" = "allow";
          "~/Library/Caches/Coursier/**" = "allow";
        };

        bash = {
          "*" = "ask";
        }
        // {
          # Shell and commands
          "man *" = "allow";
          "pwd" = "allow";
          "type *" = "allow";
          "test *" = "allow";
          "which *" = "allow";
          "command -v *" = "allow";
        }
        // {
          # System and processes
          "date *" = "allow";
          "free *" = "allow";
          "lsof *" = "allow";
          "uname *" = "allow";
          "whoami" = "allow";
          "id *" = "allow";
          "uptime" = "allow";
          "ps *" = "allow";
          "pgrep *" = "allow";
          "scutil get *" = "allow";
          "scutil --get *" = "allow";
          "scutil --dns" = "allow";
          "scutil --proxy" = "allow";
          "sw_vers *" = "allow";
          "hostname" = "allow";
        }
        // {
          # Viewing and comparison
          "cat *" = "allow";
          "nl *" = "allow";
          "head *" = "allow";
          "tail *" = "allow";
          "less *" = "allow";
          "diff *" = "allow";
          "delta" = "allow";
          "delta -- *" = "allow";
          "cmp *" = "allow";
        }
        // {
          # Filesystem and paths
          "ls *" = "allow";
          "mdls *" = "allow";
          "stat *" = "allow";
          "file *" = "allow";
          "readlink *" = "allow";
          "basename *" = "allow";
          "dirname *" = "allow";
          "realpath *" = "allow";
          "du *" = "allow";
          "df *" = "allow";
        }
        // {
          # Text processing
          "echo *" = "allow";
          "printf *" = "allow";
          "wc *" = "allow";
          "nl *" = "allow";
          "cut *" = "allow";
          "col *" = "allow";
          "comm *" = "allow";
          "paste *" = "allow";
          "join *" = "allow";
          "fold *" = "allow";
          "rev *" = "allow";
          "expand *" = "allow";
          "base64 *" = "allow";
          "unexpand *" = "allow";
          "column *" = "allow";
          "seq *" = "allow";
          "sort *" = "allow";
          "uniq *" = "allow";
          "tr *" = "allow";
          "sed *" = "allow";
          "awk *" = "allow";
        }
        // {
          # Search
          "fd" = "allow";
          "fd -- *" = "allow";
          "grep *" = "allow";
          "rg *" = "allow";
          "mdfind" = "allow";
        }
        // {
          # Structured data
          "jq *" = "allow";
          "yq *" = "allow";
          "sqlite3 --help *" = "allow";
          "sqlite3 -readonly *" = "allow";
          "xmllint --version" = "allow";
          "xmllint -- *" = "allow";
          "xmllint --format -- *" = "allow";
          "xmllint --noout -- *" = "allow";
        }
        // {
          # Binary, archive etc.
          "strings *" = "allow";
          "nm *" = "allow";
          "od *" = "allow";
          "objdump *" = "allow";
          "hexdump *" = "allow";
          "cksum *" = "allow";
          "shasum *" = "allow";
          "unzip -l *" = "allow";
          "unzip -p *" = "allow";
          "unzip -t *" = "allow";
        }
        // {
          # Network
          "dig *" = "allow";
        }
        // {
          # MacOS specific
          "codesign -d *" = "allow";
          "codesign --display *" = "allow";
          "defaults domains" = "allow";
          "defaults find *" = "allow";
          "defaults help" = "allow";
          "defaults read *" = "allow";
          "defaults read-type *" = "allow";
          "defaults -currentHost find *" = "allow";
          "defaults -currentHost help" = "allow";
          "defaults -currentHost read *" = "allow";
          "defaults -currentHost read-type *" = "allow";
          "launchctl list *" = "allow";
          "launchctl blame *" = "allow";
          "launchctl print *" = "allow";
          "launchctl print-cache *" = "allow";
          "launchctl print-disabled *" = "allow";
          "launchctl procinfo *" = "allow";
          "launchctl hostinfo" = "allow";
          "launchctl version" = "allow";
          "log show *" = "allow";
          "plutil -p *" = "allow";
          "system_profiler *" = "allow";
          "systemextensionsctl list *" = "allow";
        }
        // {
          "nix --version" = "allow";
          "nixfmt *" = "allow";
          "nix fmt *" = "allow";
          "nix help" = "allow";
          "nix help *" = "allow";
          "nix search *" = "allow";
          "nix log *" = "allow";
          "nix flake check --no-build" = "allow";
          "nix flake info *" = "allow";
          "nix flake show *" = "allow";
          "nix flake metadata *" = "allow";
          "nix flake prefetch *" = "allow";
          "nix derivation show *" = "allow";
          "nix path-info --read-only --no-write-lock-file -- *" = "allow";
          "nix profile list *" = "allow";
          "nix profile history *" = "allow";
          "nix registry list" = "allow";
          "nix registry list *" = "allow";
          "nix store gc --dry-run" = "allow";
          "nix store diff-closures -- *" = "allow";
          "nix store ls *" = "allow";
          "nix store cat *" = "allow";
          "nix store info *" = "allow";
          "nix store prefetch-file *" = "allow";
          "nix config show *" = "allow";
          "nix why-depends --read-only --no-write-lock-file -- *" = "allow";
          "nix-store --help" = "allow";
          "nix-store --gc --print-roots" = "allow";
          "nix-store --gc --print-live" = "allow";
          "nix-store --gc --print-dead" = "allow";
          "nix-inspect *" = "allow";
        }
        // {
          "brew config *" = "allow";
          "brew formulae *" = "allow";
          "brew desc *" = "allow";
          "brew doctor *" = "allow";
          "brew info *" = "allow";
          "brew leaves *" = "allow";
          "brew log *" = "allow";
          "brew list *" = "allow";
          "brew ls *" = "allow";
          "brew options *" = "allow";
          "brew outdated *" = "allow";
          "brew search *" = "allow";
          "brew tap" = "allow";
          "brew tap-info *" = "allow";
          "brew uses *" = "allow";
          "brew which-formula *" = "allow";
        }
        // {
          "herdr agent get *" = "allow";
          "herdr agent explain *" = "allow";
          "herdr agent list *" = "allow";
          "herdr agent read *" = "allow";
          "herdr integration status *" = "allow";
          "herdr pane get *" = "allow";
          "herdr pane current *" = "allow";
          "herdr pane edges *" = "allow";
          "herdr pane layout *" = "allow";
          "herdr pane list *" = "allow";
          "herdr pane process-info *" = "allow";
          "herdr pane read *" = "allow";
          "herdr plugin list *" = "allow";
          "herdr plugin log*" = "allow";
          "herdr session list *" = "allow";
          "herdr status *" = "allow";
          "herdr tab get *" = "allow";
          "herdr tab list *" = "allow";
          "herdr workspace get *" = "allow";
          "herdr workspace list *" = "allow";
          "herdr worktree list *" = "allow";
        }
        // {
          "rex __internal skill *" = "allow";
          "rex --help" = "allow";
          "rex * --help" = "allow";
          "rex help *" = "allow";
          "rex version *" = "allow";
          "rex whoami *" = "allow";
          "rex ls *" = "allow";
          "rex list *" = "allow";
          "rex capture *" = "allow";
          "rex wait *" = "allow";
          "rex events *" = "allow";
          "rex actions *" = "allow";
          "rex keymap *" = "allow";
          "rex session ls *" = "allow";
          "rex session list *" = "allow";
          "rex session inspect *" = "allow";
          "rex window ls *" = "allow";
          "rex window list *" = "allow";
          "rex window inspect *" = "allow";
          "rex block ls *" = "allow";
          "rex block list *" = "allow";
          "rex block inspect *" = "allow";
          "rex block types *" = "allow";
          "rex block capture *" = "allow";
          "rex block stream *" = "allow";
          "rex block call * process" = "allow";
          "rex block call * modes" = "allow";
          "rex client ls *" = "allow";
          "rex client list *" = "allow";
          "rex client inspect *" = "allow";
          "rex api ls *" = "allow";
          "rex api list *" = "allow";
          "rex api describe *" = "allow";
          "rex server status *" = "allow";
          "rex server logs *" = "allow";
          "rex config check *" = "allow";
          "rex home" = "allow";
          "rex hosts" = "allow";
          "rex hosts list *" = "allow";
          "rex hosts check *" = "allow";
          "rex terminfo status *" = "allow";
          "rex terminfo show *" = "allow";
          "rex skill status *" = "allow";
          "rex skill show *" = "allow";
        }
        // {
          "git blame *" = "allow";
          "git branch" = "allow";
          "git branch --all" = "allow";
          "git branch --contains *" = "allow";
          "git branch --list *" = "allow";
          "git branch --remotes" = "allow";
          "git branch --show-current" = "allow";
          "git branch -a" = "allow";
          "git branch -r" = "allow";
          "git branch -v" = "allow";
          "git branch -vv" = "allow";
          "git cat-file *" = "allow";
          "git check-ignore *" = "allow";
          "git config --get *" = "allow";
          "git config get *" = "allow";
          "git config list *" = "allow";
          "git config user.email" = "allow";
          "git cherry *" = "allow";
          "git count-objects *" = "allow";
          "git describe *" = "allow";
          "git diff *" = "allow";
          "git diff-tree *" = "allow";
          "git for-each-ref *" = "allow";
          "git fsck" = "allow";
          "git grep *" = "allow";
          "git hash-object *" = "allow";
          "git log *" = "allow";
          "git merge-base *" = "allow";
          "git show *" = "allow";
          "git show-ref *" = "allow";
          "git shortlog *" = "allow";
          "git stash list *" = "allow";
          "git stash show *" = "allow";
          "git status *" = "allow";
          "git submodule status *" = "allow";
          "git tag -l *" = "allow";
          "git tag --list *" = "allow";
          "git tag --contains *" = "allow";
          "git tag --merged *" = "allow";
          "git tag --no-contains *" = "allow";
          "git tag --no-merged *" = "allow";
          "git tag --points-at *" = "allow";
          "git range-diff *" = "allow";
          "git rebase --show-current-patch *" = "allow";
          "git reflog show *" = "allow";
          "git remote -v" = "allow";
          "git remote show *" = "allow";
          "git remote get-url *" = "allow";
          "git rev-list *" = "allow";
          "git rev-parse *" = "allow";
          "git ls-files *" = "allow";
          "git ls-tree *" = "allow";
          "git ls-remote *" = "allow";
          "git hash-object -- *" = "allow";
          "git verify-commit *" = "allow";
          "git verify-tag *" = "allow";
          "git worktree list *" = "allow";
          "git --version" = "allow";
        }
        // lib.optionalAttrs config.dotfiles.github.enable {
          "gh alias list *" = "allow";
          "gh api --method GET *" = "allow";
          "gh api user" = "allow";
          "gh auth status" = "allow";
          "gh auth status *" = "allow";
          "gh cache list *" = "allow";
          "gh config get *" = "allow";
          "gh config list" = "allow";
          "gh discussion list *" = "allow";
          "gh discussion view *" = "allow";
          "gh extension list" = "allow";
          "gh extension list *" = "allow";
          "gh extension search *" = "allow";
          "gh gist list *" = "allow";
          "gh gist view *" = "allow";
          "gh issue list *" = "allow";
          "gh issue status *" = "allow";
          "gh issue view *" = "allow";
          "gh label list *" = "allow";
          "gh org list *" = "allow";
          "gh pr checks *" = "allow";
          "gh pr diff *" = "allow";
          "gh pr list *" = "allow";
          "gh pr status *" = "allow";
          "gh pr view *" = "allow";
          "gh release list *" = "allow";
          "gh release view *" = "allow";
          "gh repo list *" = "allow";
          "gh repo view *" = "allow";
          "gh ruleset check *" = "allow";
          "gh ruleset list *" = "allow";
          "gh ruleset view *" = "allow";
          "gh run list *" = "allow";
          "gh run view *" = "allow";
          "gh run watch *" = "allow";
          "gh search *" = "allow";
          "gh secret list" = "allow";
          "gh secret list *" = "allow";
          "gh stack view" = "allow";
          "gh stack view *" = "allow";
          "gh status *" = "allow";
          "gh variable list *" = "allow";
          "gh variable get *" = "allow";
          "gh workflow list *" = "allow";
          "gh workflow view *" = "allow";
          "gh-branch-info *" = "allow";
          "gh-discussion-search *" = "allow";
          "gh-pr-inline-comments *" = "allow";
          "gh-read-file *" = "allow";
          "gh-ref-sha *" = "allow";
          "gh-repo-tree *" = "allow";
          "gh --help" = "allow";
          "gh --version" = "allow";
          "gh --version 2>&1" = "allow";
          "gh api --help" = "allow";
          "gh dash --version" = "allow";
          "gh help *" = "allow";
          "gh pr edit --help" = "allow";
          "gh release edit --help" = "allow";
          "gh repo fork --help" = "allow";
          "gh stack --help" = "allow";
          "gh stack --version" = "allow";
          "gh stack add --help" = "allow";
          "gh stack checkout --help" = "allow";
          "gh stack init --help" = "allow";
          "gh stack link --help" = "allow";
          "gh stack modify --help" = "allow";
          "gh stack push --help" = "allow";
          "gh stack rebase --help" = "allow";
          "gh stack submit --help" = "allow";
          "gh stack switch --help" = "allow";
          "gh stack sync --help" = "allow";
          "gh stack unstack --help" = "allow";
          "gh version" = "allow";
          "gh version *" = "allow";
          "gh workflow run --help" = "allow";
        }
        // lib.optionalAttrs config.dotfiles.docker.enable {
          "docker compose config" = "allow";
          "docker compose logs *" = "allow";
          "docker compose ps *" = "allow";
          "docker container ls *" = "allow";
          "docker context ls *" = "allow";
          "docker diff *" = "allow";
          "docker history *" = "allow";
          "docker image ls *" = "allow";
          "docker images *" = "allow";
          "docker info *" = "allow";
          "docker inspect *" = "allow";
          "docker logs *" = "allow";
          "docker network ls *" = "allow";
          "docker port *" = "allow";
          "docker ps *" = "allow";
          "docker search *" = "allow";
          "docker stats --no-stream *" = "allow";
          "docker system df *" = "allow";
          "docker top *" = "allow";
          "docker version *" = "allow";
          "docker volume ls *" = "allow";
        }
        // lib.optionalAttrs config.dotfiles.k8s.enable {
          "kubectl api-resources *" = "allow";
          "kubectl api-versions *" = "allow";
          "kubectl cluster-info" = "allow";
          "kubectl config view" = "allow";
          "kubectl get *" = "allow";
          "kubectl describe *" = "allow";
          "kubectl events *" = "allow";
          "kubectl explain *" = "allow";
          "kubectl logs *" = "allow";
          "kubectl top *" = "allow";
          "kubectl version *" = "allow";
          "kubectl rollout status *" = "allow";
          "kubectl rollout history *" = "allow";
          "kubectl auth can-i *" = "allow";
          "kubectl config current-context *" = "allow";
          "kubectl config get-contexts *" = "allow";
        }
        // lib.optionalAttrs config.dotfiles.terraform.enable {
          "terraform fmt *" = "allow";
          "terraform validate *" = "allow";
        }
        // lib.optionalAttrs config.dotfiles.snowflake.enable {
          "snow sql --query *" = "allow";
          "snow sql -q *" = "allow";
        }
        // lib.optionalAttrs config.dotfiles.gradle.enable {
          "./gradlew --version" = "allow";
          "./gradlew compileKotlin" = "allow";
          "./gradlew compileTestKotlin" = "allow";
          "./gradlew dependencies" = "allow";
          "./gradlew test" = "allow";
          "./gradlew test --tests *" = "allow";
          "./gradlew detekt" = "allow";
          "./gradlew help" = "allow";
          "./gradlew ktlintCheck" = "allow";
          "./gradlew ktlintFormat" = "allow";
          "./gradlew projects" = "allow";
          "./gradlew tasks" = "allow";
          "./gradlew tasks --all" = "allow";
        }
        // {
          # Java
          "java -version" = "allow";
          "jar tf *" = "allow";
          "jar -tf *" = "allow";
          "javap *" = "allow";
          "jps *" = "allow";
        }
        // {
          "az account show *" = "allow";
          "az extension list *" = "allow";
          "az extension list-available *" = "allow";
          "az functionapp list *" = "allow";
          "az functionapp show *" = "allow";
          "az monitor app-insights query *" = "allow";
          "az monitor metrics list *" = "allow";
          "az monitor metrics list-definitions *" = "allow";
          "az monitor log-analytics query *" = "allow";
          "az monitor log-analytics workspace show *" = "allow";
          "az resource show *" = "allow";
        }
        // lib.optionalAttrs config.dotfiles.google.enable {
          "gws calendar +agenda" = "allow";
          "gws calendar calendarList list *" = "allow";
          "gws calendar events list *" = "allow";
          "gws docs documents get *" = "allow";
          "gws drive files list *" = "allow";
          "gws gmail +triage" = "allow";
          "gws gmail users messages list *" = "allow";
          "gws gmail users messages get *" = "allow";
          "gws meet conferenceRecords list *" = "allow";
          "gws meet conferenceRecords participants list *" = "allow";
          "gws people people searchDirectoryPeople *" = "allow";
          "gws schema *" = "allow";
          "gws sheets spreadsheets get *" = "allow";
          "gws sheets spreadsheets values get *" = "allow";
        }
        // lib.optionalAttrs config.dotfiles.home-automation.enable {
          "hass-cli --help" = "allow";
          "hass-cli --version" = "allow";
          "hass-cli -o json area list *" = "allow";
          "hass-cli -o json config full *" = "allow";
          "hass-cli -o json config integrations *" = "allow";
          "hass-cli -o json config release *" = "allow";
          "hass-cli -o json device list *" = "allow";
          "hass-cli -o json device list-by-area *" = "allow";
          "hass-cli -o json entity list *" = "allow";
          "hass-cli -o json event watch *" = "allow";
          "hass-cli -o json info *" = "allow";
          "hass-cli -o json integration info *" = "allow";
          "hass-cli -o json integration list *" = "allow";
          "hass-cli -o json integration list-disabled *" = "allow";
          "hass-cli -o json integration list-loaded *" = "allow";
          "hass-cli -o json integration list-unloaded *" = "allow";
          "hass-cli -o json raw get *" = "allow";
          "hass-cli -o json service list *" = "allow";
          "hass-cli -o json state get *" = "allow";
          "hass-cli -o json state history *" = "allow";
          "hass-cli -o json state list *" = "allow";
          "hass-cli -o json system health *" = "allow";
          "hass-cli -o json system log *" = "allow";
          "hass-cli -o json template *" = "allow";
          "aioesphomeapi-discover-once" = "allow";
          "script -q /dev/null aioesphomeapi-logs *" = "allow";
        }
        // lib.optionalAttrs config.dotfiles.wolt-tools.enable {
          "live-config *" = "allow";
          "vault policy read *" = "allow";
          "vault status *" = "allow";
          "vault token capabilities *" = "allow";
        }
        // lib.optionalAttrs config.dotfiles.ai.work-mcps.enable {
          "jira issue list *" = "allow";
          "jira issue view *" = "allow";
          "jira epic list *" = "allow";
          "jira me *" = "allow";
        };
      }
      // lib.optionalAttrs config.dotfiles.ai.work-mcps.enable {
        "atlassian*" = "ask";
        "atlassian*_get*" = "allow";
        "atlassian*_search*" = "allow";
        "atlassian*_lookup*" = "allow";
        "atlassian*_fetch*" = "allow";
        "atlassian*_atlassianUserInfo" = "allow";

        "glean_*" = "ask";

        "linear_*" = "ask";
        "linear_get*" = "allow";
        "linear_list*" = "allow";
        "linear_search*" = "allow";

        "rootly_*" = "ask";
        "rootly_get*" = "allow";
        "rootly_list*" = "allow";
        "rootly_find*" = "allow";
        "rootly_check*" = "allow";
        "rootly_collect*" = "allow";
        "rootly_search*" = "allow";
        "rootly_suggest*" = "allow";

        "slack_*" = "ask";
        "slack_*get*" = "allow";
        "slack_*list*" = "allow";
        "slack_*read*" = "allow";
        "slack_*search*" = "allow";
      };
    };
  };
}
