# Карта навыков 2025 — чек‑лист и мини‑практики

## 0 → 1: База
### Linux
- Навигация и права: `ls -la`, `chmod/chown`, `umask`, ACL.
- Процессы и логи: `ps`, `top/htop`, `systemctl`, `journalctl -u svc.service --since -1h`.
- Сети: `ip addr/route`, `ss -lntp`, `tcpdump -i any port 443 -w out.pcap`, `nft list ruleset`.
- Пакеты и конфиги: где лежат unit-файлы, каталоги `/etc`, `/var/log`, `/usr/lib/systemd/system`.

### Сети
- TCP 3-way handshake, MTU/MSS, базовый congestion control.
- DNS: A/AAAA/CNAME/TXT, TTL; диагностика `dig`, `drill`, `nslookup`.
- HTTP/1.1 vs HTTP/2/3; `curl -v`, `--http2`, `--http3`.
- TLS: цепочка доверия, SNI, ALPN; диагностика `openssl s_client -connect host:443 -servername host`.
- Облако: VPC/VNet, маршрутизация, NAT, security groups.

### Git (база)
- init/clone, status, diff, add, restore; .gitignore
- commit (осмысленные сообщения), log, blame
- remote add/origin, fetch/pull, push -u
- branch/switch, merge, разрешение конфликтов, mergetool
- PR/MR этикет: маленькие диффы, описания, чек-листы

## 1 → 2: Ускоряемся
### Git (продвинуто)
- interactive rebase, squash/fixup; rebase vs merge
- partial staging `-p`, stash `--keep-index`
- `cherry-pick -x`, `revert` vs `reset --hard`
- `bisect run` для охоты на регресс
- `worktree` для параллельных веток
- подписанные теги/релизы (по необходимости)

### IaC
- OpenTofu/Terraform: state, модули, backend, план/апплай, drift detection
- Helm: values, зависимости, `helm diff`, репозитории
- Kustomize: оверлеи, патчи, стратегические мерджи
- Policy-as-Code: OPA/Conftest, Checkov в CI

### CI/CD и GitOps
- Reusable workflows / шаблоны джоб; кэш; матрицы билдов
- OIDC вместо long‑lived ключей
- Docker buildx + SBOM + provenance
- GitOps (Argo CD): health, sync-policy, автопромо окружений

## Практика: 30/60/90
- 30 дней: ежедневно 1 час Linux+сети; Git rebase/worktree; собрать простой CI.
- 60 дней: OpenTofu-модули + Helm-чарт; GitOps на Argo CD.
- 90 дней: dev→staging→prod, политики и алерты; отчёт по DORA-метрикам.

---
Материалы ниже: примеры YAML для GitHub Actions и GitLab CI, манифест Argo CD, Kustomize-оверлей, OpenTofu шаблон.
