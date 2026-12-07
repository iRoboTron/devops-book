# Инструментарий администратора: 300+ утилит на все случаи

> **Черновик книги 31** — каталог инструментов для DevOps-инженера и системного администратора.  
> Последнее обновление: 2026-05-12  
> Источники: [awesome-selfhosted](https://awesome-selfhosted.net/), [awesome-sysadmin](https://github.com/awesome-foss/awesome-sysadmin), личный опыт + веб-исследование.  
> **Раздел 31** — AI-инструменты добавлен 2026-05-12.

---

## Легенда

| Поле | Значение |
|---|---|
| **Self** | Self-hosted, на своём сервере |
| **Corp** | Используется в корпоративной среде |
| **SaaS** | Только облако/подписка |
| **⭐** | Просто, запускается за 5 минут |
| **⭐⭐** | Средне, нужно разобраться |
| **⭐⭐⭐** | Сложно, нужна экспертиза |
| **🐳** | Официальный Docker-образ есть |

---

## Содержание

1. [Сеть и VPN](#1-сеть-и-vpn)
2. [Reverse Proxy и Load Balancer](#2-reverse-proxy-и-load-balancer)
3. [DNS и блокировка рекламы](#3-dns-и-блокировка-рекламы)
4. [Мониторинг и метрики](#4-мониторинг-и-метрики)
5. [Логирование и трейсинг](#5-логирование-и-трейсинг)
6. [Алерты и Uptime](#6-алерты-и-uptime)
7. [Аутентификация, SSO, IAM](#7-аутентификация-sso-iam)
8. [Менеджеры паролей](#8-менеджеры-паролей)
9. [Управление секретами](#9-управление-секретами)
10. [Firewall, IDS/IPS, WAF](#10-firewall-idsips-waf)
11. [Почтовые серверы](#11-почтовые-серверы)
12. [Файловое хранилище и синхронизация](#12-файловое-хранилище-и-синхронизация)
13. [Медиа-серверы и фото](#13-медиа-серверы-и-фото)
14. [Базы данных](#14-базы-данных)
15. [Очереди и брокеры сообщений](#15-очереди-и-брокеры-сообщений)
16. [Backup и восстановление](#16-backup-и-восстановление)
17. [Git-хостинг](#17-git-хостинг)
18. [CI/CD](#18-cicd)
19. [Контейнеры и оркестрация](#19-контейнеры-и-оркестрация)
20. [Infrastructure as Code](#20-infrastructure-as-code)
21. [Управление серверами и панели](#21-управление-серверами-и-панели)
22. [Домашние дашборды (Homepage)](#22-домашние-дашборды-homepage)
23. [Домашняя автоматизация](#23-домашняя-автоматизация)
24. [Документация и вики](#24-документация-и-вики)
25. [Проект-менеджмент и тикеты](#25-проект-менеджмент-и-тикеты)
26. [Коммуникации и чаты](#26-коммуникации-и-чаты)
27. [Dev-инструменты](#27-dev-инструменты)
28. [Аналитика и веб-трекинг](#28-аналитика-и-веб-трекинг)
29. [IPAM, CMDB и сетевые инструменты](#29-ipam-cmdb-и-сетевые-инструменты)
30. [Виртуализация и гипервизоры](#30-виртуализация-и-гипервизоры)
31. [AI: Локальные LLM и инфраструктура](#31-ai-локальные-llm-и-инфраструктура)
32. [AI: Coding Agents и ассистенты](#32-ai-coding-agents-и-ассистенты)
33. [AI: RAG, агенты и автоматизация](#33-ai-rag-агенты-и-автоматизация)
34. [AI: AIOps — мониторинг и наблюдаемость](#34-ai-aiops--мониторинг-и-наблюдаемость)
35. [AI: Безопасность и SIEM](#35-ai-безопасность-и-siem)
36. [Как использовать AI в работе администратора](#36-как-использовать-ai-в-работе-администратора)

---

## 1. Сеть и VPN

> Инструменты для организации приватных сетей, туннелей и безопасного удалённого доступа.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [WireGuard](https://www.wireguard.com/) | Современный VPN-протокол. Быстрый, простой, встроен в ядро Linux 5.6+. Основа для большинства mesh-решений | Self/Corp | ⭐⭐ | ✅ | OpenVPN, IPsec |
| 2 | [Tailscale](https://tailscale.com/) | Managed mesh VPN на базе WireGuard. Нет своего сервера — Tailscale берёт на себя координацию. Работает за NAT | Self/Corp | ⭐ | ✅ | Headscale+WG, ZeroTier |
| 3 | [Headscale](https://headscale.net/) | Self-hosted координационный сервер для Tailscale. Используешь официальные Tailscale-клиенты, но инфраструктура твоя | Self | ⭐⭐ | ✅ | Tailscale |
| 4 | [ZeroTier](https://www.zerotier.com/) | Virtual Layer-2/3 сеть. Более гибкий чем Tailscale, поддерживает broadcast, multicast, кастомные маршруты | Self/Corp | ⭐⭐ | ✅ | Tailscale, NetBird |
| 5 | [NetBird](https://netbird.io/) | Self-hosted mesh VPN на WireGuard. Весь стек разворачивается на своём сервере — координация, UI, relay | Self/Corp | ⭐⭐ | ✅ | Tailscale, Netmaker |
| 6 | [Netmaker](https://www.netmaker.io/) | WireGuard mesh с веб-интерфейсом. Site-to-site VPN, Kubernetes-интеграция, enterprise-версия | Corp | ⭐⭐⭐ | ✅ | NetBird, Tailscale |
| 7 | [OpenVPN](https://openvpn.net/) | Классический VPN, 20+ лет на рынке. Широкая поддержка клиентов, работает везде | Self/Corp | ⭐⭐ | ✅ | WireGuard, Cisco AnyConnect |
| 8 | [Firezone](https://www.firezone.dev/) | Zero-trust access platform на WireGuard. SSO, политики доступа, аудит. Self-hosted или SaaS | Corp | ⭐⭐ | ✅ | Tailscale, Teleport |
| 9 | [Teleport](https://goteleport.com/) | Access plane для SSH, k8s, БД, веб-приложений. Identity-aware, session recording, аудит. Много используется в enterprise | Corp | ⭐⭐⭐ | ✅ | Bastion host, PAM |
| 10 | [Cloudflare Tunnel](https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/) | Туннель от Cloudflare: пробрасывает сервис в интернет без открытых портов. SaaS-контроль, бесплатно для базового | Self/Corp | ⭐ | ✅ | ngrok, frp |
| 11 | [ngrok](https://ngrok.com/) | Быстрый туннель для разработки и демо. Один бинарник, работает за NAT. SaaS, есть self-hosted | Self | ⭐ | ✅ | Cloudflare Tunnel, frp |
| 12 | [frp](https://github.com/fatedier/frp) | Fast Reverse Proxy. Self-hosted ngrok. Проброс TCP/UDP/HTTP через свой сервер | Self | ⭐⭐ | ✅ | ngrok, rathole |
| 13 | [rathole](https://github.com/rapiz1/rathole) | Rust-альтернатива frp. Очень эффективный туннель, минимальное потребление ресурсов | Self | ⭐⭐ | ✅ | frp, ngrok |
| 14 | [Nebula](https://github.com/slackhq/nebula) | Overlay mesh network от Slack. Масштабируемый, используется в больших инфраструктурах | Corp | ⭐⭐⭐ | ✅ | ZeroTier, WireGuard |
| 15 | [StrongSwan](https://www.strongswan.org/) | IPsec VPN. Enterprise-стандарт, поддерживает IKEv2, EAP, совместим с Cisco/Juniper | Corp | ⭐⭐⭐ | ✅ | OpenVPN, WireGuard |
| 16 | [OpenConnect / ocserv](https://ocserv.gitlab.io/www/) | SSL VPN совместимый с Cisco AnyConnect. Широко применяется в корпоративной среде | Corp | ⭐⭐ | ✅ | OpenVPN, StrongSwan |
| 17 | [Squid Proxy](http://www.squid-cache.org/) | HTTP/HTTPS прокси-сервер с кешированием. Классика для корпоративных сетей, фильтрация контента | Corp | ⭐⭐ | ✅ | Privoxy, 3proxy |
| 18 | [SoftEther VPN](https://www.softether.org/) | Multi-protocol VPN сервер (L2TP, SSTP, OpenVPN, EtherIP). Открытый, из Японии | Self/Corp | ⭐⭐ | ✅ | OpenVPN |
| 19 | [Dante](https://www.inet.no/dante/) | SOCKS5/SOCKS4 прокси-сервер. Используется для проксирования трафика приложений | Corp | ⭐⭐ | ❌ | 3proxy, microsocks |
| 20 | [Xray-core](https://github.com/XTLS/Xray-core) | Продвинутый прокси/туннель: VLESS, VMESS, Trojan, Reality. Популярен для обхода DPI | Self | ⭐⭐⭐ | ✅ | V2Ray, Sing-Box |

---

## 2. Reverse Proxy и Load Balancer

> Принимают входящие запросы и перенаправляют к внутренним сервисам. Часто берут на себя TLS-терминацию.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Nginx](https://nginx.org/) | Стандарт де-факто. Веб-сервер + reverse proxy + LB. Огромная экосистема, документация на каждый случай | Self/Corp | ⭐⭐ | ✅ | Apache, Caddy |
| 2 | [Caddy](https://caddyserver.com/) | Автоматический HTTPS из коробки. Caddyfile — 3 строки и всё работает. Лучший выбор для нового проекта | Self/Corp | ⭐ | ✅ | Nginx, Traefik |
| 3 | [Traefik](https://traefik.io/) | Proxy для Docker и k8s. Читает labels/annotations и настраивает маршруты автоматически. Let's Encrypt встроен | Self/Corp | ⭐⭐ | ✅ | Nginx, Caddy |
| 4 | [HAProxy](https://www.haproxy.org/) | Чемпион по производительности и надёжности. Гибкий LB с ACL, sticky sessions, health checks. Enterprise-уровень | Corp | ⭐⭐⭐ | ✅ | Nginx, Envoy |
| 5 | [Nginx Proxy Manager](https://nginxproxymanager.com/) | Nginx с красивым веб-GUI. Управление хостами, SSL через Let's Encrypt — всё мышкой | Self | ⭐ | ✅ | Traefik, Caddy |
| 6 | [Apache HTTP Server](https://httpd.apache.org/) | Ветеран веб-серверов. .htaccess, mod_rewrite, широкая поддержка хостинг-панелей | Self/Corp | ⭐⭐ | ✅ | Nginx |
| 7 | [Envoy](https://www.envoyproxy.io/) | High-performance proxy, написан на C++. Основа Istio, используется в Google/Lyft | Corp | ⭐⭐⭐ | ✅ | HAProxy, Traefik |
| 8 | [OpenResty](https://openresty.org/) | Nginx + LuaJIT. Программируемый proxy, API gateway | Corp | ⭐⭐⭐ | ✅ | Nginx + njs |
| 9 | [BunkerWeb](https://github.com/bunkerity/bunkerweb) | Nginx + WAF из коробки. ModSecurity, ботовые фильтры, rate limiting — security-first proxy | Self/Corp | ⭐⭐ | ✅ | Nginx + ModSecurity |
| 10 | [Pingora](https://github.com/cloudflare/pingora) | Rust HTTP proxy от Cloudflare. Используется в production Cloudflare. Фреймворк для написания своих proxy | Corp | ⭐⭐⭐ | ❌ | Envoy, Nginx |
| 11 | [Lighttpd](https://www.lighttpd.net/) | Лёгкий веб-сервер, экономичный по памяти. Популярен на встраиваемых системах и Raspberry Pi | Self | ⭐⭐ | ✅ | Nginx |
| 12 | [Varnish Cache](https://varnish-cache.org/) | HTTP accelerator / reverse proxy с агрессивным кешированием. VCL-язык для правил | Corp | ⭐⭐⭐ | ✅ | Nginx proxy_cache |

---

## 3. DNS и блокировка рекламы

> Авторитетные DNS-серверы, рекурсивные резолверы, сетевая блокировка рекламы.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Pi-hole](https://pi-hole.net/) | Сетевой блокировщик рекламы. DNS sinkhole для всей домашней/офисной сети. Огромная база блок-листов | Self | ⭐ | ✅ | AdGuard Home |
| 2 | [AdGuard Home](https://adguard.com/en/adguard-home/overview.html) | Современная альтернатива Pi-hole. DoH/DoT/DoQ из коробки, фильтрация per-client, лучший UI | Self | ⭐ | ✅ | Pi-hole |
| 3 | [Unbound](https://nlnetlabs.nl/projects/unbound/about/) | Рекурсивный DNS-резолвер. Запрашивает корневые серверы напрямую, без посредников. Часто ставят за Pi-hole/AdGuard | Self | ⭐⭐ | ✅ | BIND9, PowerDNS Recursor |
| 4 | [Technitium DNS](https://technitium.com/dns/) | Авторитетный + рекурсивный DNS в одном. Веб-UI, блокировка рекламы, зоны, DNSSEC | Self | ⭐ | ✅ | Pi-hole, BIND9 |
| 5 | [PowerDNS](https://www.powerdns.com/) | Авторитетный DNS-сервер. Хранит зоны в БД (MySQL, PostgreSQL). Масштабируемый, enterprise | Corp | ⭐⭐⭐ | ✅ | BIND9, Knot DNS |
| 6 | [BIND9](https://www.isc.org/bind/) | Самый распространённый DNS-сервер в мире. Полная поддержка зон, DNSSEC, сложных конфигураций | Corp | ⭐⭐⭐ | ✅ | PowerDNS, Knot DNS |
| 7 | [CoreDNS](https://coredns.io/) | Гибкий DNS-сервер на Go, плагинная архитектура. Стандартный DNS в Kubernetes (kube-dns) | Corp | ⭐⭐ | ✅ | BIND9 |
| 8 | [Knot DNS](https://www.knot-dns.cz/) | Высокопроизводительный авторитетный DNS от CZ.NIC. Используется TLD-операторами | Corp | ⭐⭐⭐ | ✅ | PowerDNS, BIND9 |
| 9 | [dnsmasq](https://thekelleys.org.uk/dnsmasq/doc.html) | DNS + DHCP + TFTP в одном лёгком демоне. Основа многих роутеров и встраиваемых систем | Self | ⭐⭐ | ❌ | Unbound |
| 10 | [Hickory DNS](https://github.com/hickory-dns/hickory-dns) | Новый DNS-сервер на Rust (бывший Trust-DNS). Безопасный, async-first | Self | ⭐⭐⭐ | ✅ | BIND9, CoreDNS |

---

## 4. Мониторинг и метрики

> Сбор, хранение и визуализация метрик инфраструктуры, сервисов и приложений.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Prometheus](https://prometheus.io/) | Pull-based сбор метрик. Стандарт cloud-native / Kubernetes. Alertmanager в комплекте | Self/Corp | ⭐⭐ | ✅ | VictoriaMetrics, Zabbix |
| 2 | [Grafana](https://grafana.com/) | Визуализация данных из любого источника. Дашборды, плагины, алерты. Де-факто стандарт | Self/Corp | ⭐⭐ | ✅ | Kibana, Chronograf |
| 3 | [Zabbix](https://www.zabbix.com/) | Мониторинг всего: серверы, сетевые устройства, SNMP, JMX, IPMI. Single pane of glass | Corp | ⭐⭐⭐ | ✅ | Nagios, Checkmk |
| 4 | [Netdata](https://www.netdata.cloud/) | Метрики в реальном времени с нулевой конфигурацией. Тысячи метрик сразу после установки | Self | ⭐ | ✅ | Prometheus + Node Exporter |
| 5 | [VictoriaMetrics](https://victoriametrics.com/) | Высокопроизводительная TSDB, замена Prometheus + Mimir. В 5-10x меньше места, быстрее | Corp | ⭐⭐ | ✅ | Prometheus, InfluxDB |
| 6 | [Checkmk](https://checkmk.com/) | «Zabbix done right». Автообнаружение сервисов, мощный движок, хороший UI | Corp | ⭐⭐ | ✅ | Zabbix, Nagios |
| 7 | [Nagios](https://www.nagios.org/) | Ветеран мониторинга (1999). Огромная экосистема плагинов. Активно используется в enterprise | Corp | ⭐⭐⭐ | ✅ | Zabbix, Icinga |
| 8 | [Icinga](https://icinga.com/) | Форк Nagios с современным UI и REST API. Популярен в немецких enterprise | Corp | ⭐⭐⭐ | ✅ | Nagios, Zabbix |
| 9 | [LibreNMS](https://www.librenms.org/) | Сетевой мониторинг: коммутаторы, маршрутизаторы, SNMP. Автообнаружение | Corp | ⭐⭐ | ✅ | Zabbix, PRTG |
| 10 | [Grafana Mimir](https://grafana.com/oss/mimir/) | Horizontally scalable Prometheus. Долгосрочное хранение метрик в S3 | Corp | ⭐⭐⭐ | ✅ | VictoriaMetrics, Thanos |
| 11 | [SigNoz](https://signoz.io/) | Unified observability: метрики + логи + трейсы в одном UI. Self-hosted альтернатива Datadog | Corp | ⭐⭐ | ✅ | Datadog, New Relic |
| 12 | [InfluxDB](https://www.influxdata.com/) | Time-series база данных. Хорошо работает с IoT и embedded-метриками | Self/Corp | ⭐⭐ | ✅ | TimescaleDB, VictoriaMetrics |
| 13 | [Telegraf](https://www.influxdata.com/time-series-platform/telegraf/) | Агент сбора метрик от InfluxData. 300+ плагинов, отправляет в любую TSDB | Self/Corp | ⭐ | ✅ | Prometheus exporters |
| 14 | [Thanos](https://thanos.io/) | Расширение Prometheus: долгосрочное хранение + глобальный view нескольких кластеров | Corp | ⭐⭐⭐ | ✅ | Grafana Mimir |
| 15 | [OpenObserve](https://openobserve.ai/) | Rust-based метрики + логи + трейсы. 140x меньше места чем ELK. Молодой, быстрорастущий | Self/Corp | ⭐⭐ | ✅ | SigNoz, ELK |
| 16 | [Scrutiny](https://github.com/AnalogJ/scrutiny) | S.M.A.R.T. мониторинг дисков с красивым UI и алертами | Self | ⭐ | ✅ | smartmontools |
| 17 | [Glances](https://nicolargo.github.io/glances/) | Кросс-платформенный системный монитор (top на стероидах). Web API, Docker, export в Grafana | Self | ⭐ | ✅ | htop, btop |
| 18 | [ntopng](https://www.ntop.org/) | Анализ сетевого трафика в реальном времени. Топ хостов/протоколов/флюксов | Corp | ⭐⭐ | ✅ | Wireshark, Zeek |

---

## 5. Логирование и трейсинг

> Сбор, агрегация и поиск по логам. Распределённый трейсинг запросов.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Grafana Loki](https://grafana.com/oss/loki/) | «Prometheus для логов». Индексирует только метаданные, хранит тексты дёшево в S3. Pull + push | Self/Corp | ⭐⭐ | ✅ | ELK, Graylog |
| 2 | [ELK Stack](https://www.elastic.co/elk-stack) | Elasticsearch + Logstash + Kibana. Мощный full-text search по логам. Много ест RAM | Corp | ⭐⭐⭐ | ✅ | OpenSearch, Loki |
| 3 | [OpenSearch](https://opensearch.org/) | Fork Elasticsearch под Apache 2.0 (от AWS). API-совместим с ES, без ограничений лицензии | Corp | ⭐⭐⭐ | ✅ | ELK, Graylog |
| 4 | [Graylog](https://graylog.org/) | Централизованный log management с поиском и SIEM-функциями. Хорош для compliance | Corp | ⭐⭐⭐ | ✅ | ELK, Loki |
| 5 | [Grafana Tempo](https://grafana.com/oss/tempo/) | Distributed tracing backend. Хранит трейсы в S3, интегрируется с Grafana. OpenTelemetry | Corp | ⭐⭐ | ✅ | Jaeger, Zipkin |
| 6 | [Jaeger](https://www.jaegertracing.io/) | Distributed tracing от Uber. Визуализация запросов через микросервисы. CNCF-проект | Corp | ⭐⭐ | ✅ | Zipkin, Tempo |
| 7 | [Zipkin](https://zipkin.io/) | Distributed tracing от Twitter. Простой, минималистичный. Первый из популярных | Corp | ⭐⭐ | ✅ | Jaeger |
| 8 | [OpenTelemetry Collector](https://opentelemetry.io/docs/collector/) | Vendor-neutral сборщик метрик/логов/трейсов. Стандарт CNCF. Заменяет многие агенты | Corp | ⭐⭐⭐ | ✅ | Telegraf, Fluent Bit |
| 9 | [Fluent Bit](https://fluentbit.io/) | Лёгкий log shipper (C, ~1MB). Быстро и экономично доставляет логи из контейнеров в хранилище | Self/Corp | ⭐⭐ | ✅ | Fluentd, Logstash |
| 10 | [Fluentd](https://www.fluentd.org/) | Log aggregator, старший брат Fluent Bit. Ruby, много плагинов, гибкие трансформации | Corp | ⭐⭐ | ✅ | Fluent Bit, Logstash |
| 11 | [Promtail](https://grafana.com/docs/loki/latest/send-data/promtail/) | Агент для отправки логов в Loki. Читает файлы + systemd journal + Docker logs | Self/Corp | ⭐ | ✅ | Fluent Bit, Alloy |
| 12 | [syslog-ng](https://www.syslog-ng.com/) | Классический syslog-демон с мощными фильтрами. Используется в Unix/корпоративных системах | Corp | ⭐⭐ | ✅ | rsyslog, Fluentd |

---

## 6. Алерты и Uptime

> Инструменты мониторинга доступности и отправки уведомлений.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Uptime Kuma](https://uptime.kuma.pet/) | Красивый self-hosted мониторинг uptime. HTTP/TCP/DNS/Docker/k8s. Уведомления в 90+ каналов | Self | ⭐ | ✅ | Gatus, Statping |
| 2 | [Gatus](https://github.com/TwiN/gatus) | Endpoint health dashboard на YAML. Лёгкий, быстрый, красивый. SLA-метрики | Self/Corp | ⭐ | ✅ | Uptime Kuma |
| 3 | [Alertmanager](https://prometheus.io/docs/alerting/alertmanager/) | Управление алертами от Prometheus. Группировка, дедупликация, роутинг в PagerDuty/Slack | Corp | ⭐⭐ | ✅ | Grafana Alerting |
| 4 | [Grafana OnCall](https://grafana.com/oss/oncall/) | On-call scheduling и эскалации. Self-hosted альтернатива PagerDuty | Corp | ⭐⭐ | ✅ | PagerDuty, OpsGenie |
| 5 | [Healthchecks.io](https://healthchecks.io/) | Мониторинг cron-задач. Ждёт ping, если не пришёл — алерт. Self-hosted или SaaS | Self | ⭐ | ✅ | Dead Man's Snitch |
| 6 | [ntfy](https://ntfy.sh/) | Push-уведомления через HTTP. Pub/sub, бесплатный сервер или self-hosted. Минимальный | Self | ⭐ | ✅ | Gotify, Apprise |
| 7 | [Gotify](https://gotify.net/) | Self-hosted push-уведомления. Простой REST API, Android-клиент | Self | ⭐ | ✅ | ntfy |
| 8 | [Apprise](https://github.com/caronc/apprise) | Библиотека/CLI для отправки уведомлений в 80+ сервисов (Telegram, Slack, Email, Discord...) | Self/Corp | ⭐ | ✅ | ntfy |

---

## 7. Аутентификация, SSO, IAM

> Single Sign-On, Identity Provider, управление доступом.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Keycloak](https://www.keycloak.org/) | Enterprise IAM от Red Hat. OAuth2, OIDC, SAML, LDAP, RBAC. Золотой стандарт для корп-среды | Corp | ⭐⭐⭐ | ✅ | Authentik, Casdoor |
| 2 | [Authentik](https://goauthentik.io/) | Современная open-source альтернатива Keycloak. Проще в настройке, хороший UI. Рекомендуется для self-hosting | Self/Corp | ⭐⭐ | ✅ | Keycloak, Authelia |
| 3 | [Authelia](https://www.authelia.com/) | Lightweight SSO + MFA перед reverse proxy. Container <20MB, <30MB RAM. Идеал для homelab | Self | ⭐⭐ | ✅ | Authentik |
| 4 | [Zitadel](https://zitadel.com/) | Cloud-native IAM. Go-based, Postgres. Multitenancy, human and machine users | Corp | ⭐⭐⭐ | ✅ | Keycloak, Authentik |
| 5 | [Casdoor](https://casdoor.org/) | Лёгкий IdP с поддержкой множества протоколов и провайдеров. Казуальная альтернатива Keycloak | Self/Corp | ⭐⭐ | ✅ | Authentik |
| 6 | [Dex](https://dexidp.io/) | OpenID Connect identity provider. Федерирует внешние IdP (GitHub, LDAP, SAML). Широко в k8s | Corp | ⭐⭐⭐ | ✅ | Keycloak |
| 7 | [SuperTokens](https://supertokens.com/) | Self-hosted auth для разработчиков. Drop-in аутентификация в приложение | Self | ⭐⭐ | ✅ | Auth0, Firebase Auth |
| 8 | [Kanidm](https://kanidm.com/) | Написан на Rust, security-first IAM. Радикально упрощённая модель по сравнению с LDAP | Self/Corp | ⭐⭐⭐ | ✅ | FreeIPA, OpenLDAP |
| 9 | [FreeIPA](https://www.freeipa.org/) | Integrated security для Linux-инфраструктуры. Kerberos + LDAP + DNS + NTP. Корп-уровень | Corp | ⭐⭐⭐ | ✅ | Active Directory |
| 10 | [OpenLDAP](https://www.openldap.org/) | Классический LDAP-сервер. Ядро многих корпоративных директорий | Corp | ⭐⭐⭐ | ✅ | FreeIPA, 389 Directory |
| 11 | [Pomerium](https://www.pomerium.com/) | Identity-aware proxy. Защищает веб-приложения без VPN. Context-aware access | Corp | ⭐⭐ | ✅ | Teleport, Authelia |
| 12 | [Logto](https://logto.io/) | Modern Auth платформа для продуктов. CIAM, social login, MFA. Open-source | Self | ⭐⭐ | ✅ | SuperTokens, Auth0 |

---

## 8. Менеджеры паролей

> Хранение и совместное использование паролей и секретов.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Vaultwarden](https://github.com/dani-garcia/vaultwarden) | Self-hosted сервер Bitwarden на Rust. Полная совместимость с официальными клиентами. 20MB Docker | Self | ⭐ | ✅ | Bitwarden |
| 2 | [Bitwarden](https://bitwarden.com/) | Официальный self-hosted Bitwarden. Более тяжёлый, Enterprise-функции. Или SaaS | Self/Corp | ⭐⭐ | ✅ | Vaultwarden |
| 3 | [Passbolt](https://www.passbolt.com/) | Командный менеджер паролей. GPG-шифрование, совместный доступ, audit trail | Corp | ⭐⭐ | ✅ | Vaultwarden |
| 4 | [KeePassXC](https://keepassxc.org/) | Локальный менеджер паролей. Файл .kdbx — нет сервера вообще. Кросс-платформа | Self | ⭐ | ❌ | KeePass |
| 5 | [Psono](https://psono.com/) | Open-source corporate password manager. Django backend, E2E шифрование | Corp | ⭐⭐⭐ | ✅ | Passbolt |
| 6 | [TeamPass](https://teampass.net/) | Командный менеджер паролей с папками, группами, ролями. PHP + MySQL | Corp | ⭐⭐ | ✅ | Passbolt |
| 7 | [1Password](https://1password.com/) | Коммерческий. Золотой стандарт удобства. Популярен в tech-командах. SaaS | Corp | ⭐ | ❌ | Bitwarden |
| 8 | [Padloc](https://padloc.app/) | Open-source, E2E шифрованный, self-hosted или SaaS. Красивый UI | Self | ⭐⭐ | ✅ | Vaultwarden |

---

## 9. Управление секретами

> CI/CD secrets, API-ключи, сертификаты, динамические credentials.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [HashiCorp Vault](https://www.vaultproject.io/) | Золотой стандарт secrets management. PKI, dynamic secrets, encryption as service, audit | Corp | ⭐⭐⭐ | ✅ | OpenBao, Infisical |
| 2 | [OpenBao](https://openbao.org/) | Fork Vault под Linux Foundation после смены лицензии HashiCorp. API-совместим | Corp | ⭐⭐⭐ | ✅ | Vault |
| 3 | [Infisical](https://infisical.com/) | Современный secrets manager. GitOps-friendly, CI/CD интеграции, self-hosted или SaaS | Self/Corp | ⭐⭐ | ✅ | Vault, Doppler |
| 4 | [SOPS](https://github.com/getsops/sops) | Шифрование файлов с секретами (YAML/JSON/ENV). Работает с GPG, AWS KMS, age | Self/Corp | ⭐⭐ | ✅ | git-crypt |
| 5 | [Sealed Secrets](https://github.com/bitnami-labs/sealed-secrets) | Шифрованные secrets для Kubernetes. Безопасно хранить в Git | Corp | ⭐⭐ | ✅ | External Secrets |
| 6 | [External Secrets Operator](https://external-secrets.io/) | Синхронизирует secrets из Vault/AWS/GCP в Kubernetes Secrets | Corp | ⭐⭐⭐ | ✅ | Sealed Secrets |
| 7 | [age](https://github.com/FiloSottile/age) | Современный инструмент шифрования файлов. Простой, безопасный. Замена GPG | Self/Corp | ⭐ | ❌ | GPG, SOPS |
| 8 | [Doppler](https://www.doppler.com/) | Centralized secrets для команды. SaaS, не self-hosted. Хорошие CI/CD интеграции | Corp | ⭐ | ❌ | Infisical |

---

## 10. Firewall, IDS/IPS, WAF

> Защита периметра, обнаружение вторжений, фильтрация трафика.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [UFW](https://launchpad.net/ufw) | Uncomplicated Firewall. Простая обёртка над iptables. Стандарт для Ubuntu серверов | Self | ⭐ | ❌ | firewalld, nftables |
| 2 | [nftables](https://netfilter.org/) | Современная замена iptables в ядре Linux. Более понятный синтаксис | Self/Corp | ⭐⭐ | ❌ | iptables |
| 3 | [firewalld](https://firewalld.org/) | Динамический firewall с зонами. Стандарт RHEL/CentOS/Fedora | Corp | ⭐⭐ | ❌ | UFW, nftables |
| 4 | [OPNsense](https://opnsense.org/) | Open-source firewall/router на FreeBSD. Лучший UI из open-source. VPN, IDS, proxy | Self/Corp | ⭐⭐ | ❌ | pfSense |
| 5 | [pfSense](https://www.pfsense.org/) | FreeBSD firewall/router. Старейший и наиболее известный. Большая экосистема плагинов | Self/Corp | ⭐⭐ | ❌ | OPNsense |
| 6 | [Suricata](https://suricata.io/) | IDS/IPS/NSM. Многопоточный, высокопроизводительный. Правила из Emerging Threats | Corp | ⭐⭐⭐ | ✅ | Snort, Zeek |
| 7 | [Snort](https://www.snort.org/) | Оригинальный IDS от Cisco. Огромная база правил. Используется в enterprise и ISP | Corp | ⭐⭐⭐ | ✅ | Suricata |
| 8 | [CrowdSec](https://www.crowdsec.net/) | Collaborative IPS. Анализирует логи, блокирует атаки, обменивается репутацией с сообществом | Self/Corp | ⭐ | ✅ | Fail2ban |
| 9 | [Fail2ban](https://www.fail2ban.org/) | Блокирует брутфорс по логам. Банит IP через iptables/nftables. Классика | Self | ⭐ | ✅ | CrowdSec |
| 10 | [Wazuh](https://wazuh.com/) | SIEM + XDR. Форк OSSEC. Мониторинг интегритета файлов, compliance, алерты | Corp | ⭐⭐⭐ | ✅ | OSSEC |
| 11 | [ModSecurity](https://github.com/owasp-modsecurity/ModSecurity) | Open-source WAF. Правила OWASP CRS защищают от SQLi, XSS, LFI | Self/Corp | ⭐⭐⭐ | ✅ | BunkerWeb, coraza |
| 12 | [Zeek](https://zeek.org/) | Network Analysis Framework. Пассивный анализ трафика, скриптовый язык | Corp | ⭐⭐⭐ | ✅ | Suricata (IDS-режим) |

---

## 11. Почтовые серверы

> Отправка, получение, хранение почты. Webmail. Рассылки.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Mailcow](https://mailcow.email/) | Полный почтовый стек в Docker: Postfix + Dovecot + SOGo + антиспам + веб-UI. Лучший выбор для своего домена | Self/Corp | ⭐⭐ | ✅ | Mailu, iRedMail |
| 2 | [Stalwart Mail Server](https://stalw.art/) | Новый Rust-based сервер. JMAP, IMAP, SMTP, PGP. 512MB RAM, единый бинарник. Будущее self-hosted почты | Self | ⭐⭐ | ✅ | Mailcow, docker-mailserver |
| 3 | [Mailu](https://mailu.io/) | Простой Docker-стек. Нет встроенного webmail, акцент на простоту | Self | ⭐⭐ | ✅ | Mailcow |
| 4 | [Mail-in-a-Box](https://mailinabox.email/) | Всё-в-одном для одного сервера. Bash-скрипт, настраивает всё автоматически | Self | ⭐ | ❌ | Mailcow |
| 5 | [docker-mailserver](https://github.com/docker-mailserver/docker-mailserver) | Минималистичный Docker-образ с Postfix + Dovecot. Без UI, конфиг через env | Self | ⭐⭐ | ✅ | Stalwart |
| 6 | [iRedMail](https://www.iredmail.org/) | Bash-скрипт установки полного стека (Postfix, Dovecot, Amavis). Популярен в Азии | Self/Corp | ⭐⭐ | ❌ | Mailcow |
| 7 | [Postfix](https://www.postfix.org/) | Стандарт SMTP. Половина серверов в интернете. Используется как основа всех решений выше | Corp | ⭐⭐⭐ | ✅ | Exim, Sendmail |
| 8 | [Dovecot](https://www.dovecot.org/) | Лучший IMAP/POP3 сервер. Всегда используется в паре с Postfix | Corp | ⭐⭐⭐ | ✅ | Courier |
| 9 | [Roundcube](https://roundcube.net/) | Классический PHP webmail. Устанавливается в Mailcow и iRedMail | Self/Corp | ⭐⭐ | ✅ | Snappymail |
| 10 | [Snappymail](https://snappymail.eu/) | Современный лёгкий webmail. Замена Roundcube, быстрее, меньше ресурсов | Self | ⭐⭐ | ✅ | Roundcube |
| 11 | [Listmonk](https://listmonk.app/) | Self-hosted рассылки (newsletter). Go + PostgreSQL, высокая производительность | Self | ⭐ | ✅ | Mailchimp |
| 12 | [Postal](https://postal.atech.media/) | Полнофункциональная платформа отправки писем с очередями и веб-UI | Corp | ⭐⭐⭐ | ✅ | Mailcow |
| 13 | [Modoboa](https://modoboa.org/) | Django-based почтовый хостинг с красивым admin UI | Self/Corp | ⭐⭐ | ✅ | Mailcow |
| 14 | [Haraka](https://haraka.github.io/) | SMTP сервер на Node.js. Программируемые плагины, хорош для кастомной логики | Corp | ⭐⭐⭐ | ✅ | Postfix |

---

## 12. Файловое хранилище и синхронизация

> Self-hosted облачное хранилище, синхронизация файлов, NAS.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Nextcloud](https://nextcloud.com/) | Self-hosted Google Drive/Office. Файлы, календарь, контакты, видео, 400+ приложений | Self/Corp | ⭐⭐ | ✅ | Seafile, Owncloud |
| 2 | [Syncthing](https://syncthing.net/) | P2P синхронизация без сервера. Децентрализованный, зашифрованный, работает в локалке | Self | ⭐ | ✅ | Resilio Sync |
| 3 | [MinIO](https://min.io/) | S3-совместимое object storage. Локальная замена AWS S3. Бэкенд для Nextcloud, Immich, Gitea | Self/Corp | ⭐⭐ | ✅ | Ceph, SeaweedFS |
| 4 | [Seafile](https://www.seafile.com/) | Быстрая синхронизация файлов. Блочная дедупликация, шифрование на клиенте | Self/Corp | ⭐⭐ | ✅ | Nextcloud |
| 5 | [Paperless-ngx](https://github.com/paperless-ngx/paperless-ngx) | Управление документами: OCR, теги, поиск. Замена папкам со сканами | Self | ⭐ | ✅ | Mayan EDMS |
| 6 | [Filebrowser](https://filebrowser.org/) | Веб-интерфейс для файловой системы сервера. Простой, без лишнего | Self | ⭐ | ✅ | ownCloud |
| 7 | [TrueNAS Scale](https://www.truenas.com/truenas-scale/) | Полноценная NAS-ОС на Linux. ZFS, SMB, NFS, iSCSI, приложения через k3s | Self/Corp | ⭐⭐ | ❌ | TrueNAS Core |
| 8 | [Ceph](https://ceph.io/) | Распределённая СХД: object, block, file storage. Масштаб — петабайты | Corp | ⭐⭐⭐ | ✅ | MinIO |
| 9 | [Samba](https://www.samba.org/) | SMB/CIFS для Linux. Расшаривает папки в сеть для Windows/Mac-клиентов | Self/Corp | ⭐⭐ | ✅ | NFS |
| 10 | [Rclone](https://rclone.org/) | «rsync для облаков». Синхронизация между 70+ провайдерами: S3, GCS, Dropbox, и т.д. | Self/Corp | ⭐ | ✅ | rsync |
| 11 | [Immich](https://immich.app/) | Self-hosted Google Photos. AI-распознавание лиц, геотеги, мобильные приложения | Self | ⭐ | ✅ | PhotoPrism |
| 12 | [PhotoPrism](https://photoprism.app/) | AI-фотоменеджер. TensorFlow, автокласификация, карта | Self | ⭐⭐ | ✅ | Immich |

---

## 13. Медиа-серверы и фото

> Стриминг медиа на устройства, библиотека книг/музыки/комиксов.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Jellyfin](https://jellyfin.org/) | Бесплатная open-source альтернатива Plex/Emby. Трансконвертация, множество клиентов, без подписки | Self | ⭐ | ✅ | Plex, Emby |
| 2 | [Plex](https://www.plex.tv/) | Популярный медиасервер. Polished UI, много устройств. Часть функций платная | Self | ⭐ | ✅ | Jellyfin |
| 3 | [Emby](https://emby.media/) | Между Jellyfin и Plex. Часть функций open-source, часть — платная подписка | Self | ⭐ | ✅ | Jellyfin |
| 4 | [Navidrome](https://www.navidrome.org/) | Self-hosted Spotify. Музыкальная библиотека, Subsonic API — работает с любым клиентом | Self | ⭐ | ✅ | Funkwhale |
| 5 | [Kavita](https://kavitareader.com/) | Сервер для книг и манги. PDF, CBR, CBZ, EPUB. Красивый веб-ридер | Self | ⭐ | ✅ | Komga |
| 6 | [Komga](https://komga.org/) | Сервер для комиксов/манги. Opds, веб-ридер, Tachiyomi совместим | Self | ⭐ | ✅ | Kavita |
| 7 | [Audiobookshelf](https://www.audiobookshelf.org/) | Сервер аудиокниг и подкастов. iOS/Android приложения, синхронизация позиции | Self | ⭐ | ✅ | Booksonic |
| 8 | [Stash](https://stashapp.cc/) | Медиасервер для видео с автотегированием | Self | ⭐⭐ | ✅ | Jellyfin |
| 9 | [Readarr](https://readarr.com/) | Менеджер электронных книг. Часть экосистемы \*arr | Self | ⭐⭐ | ✅ | Calibre |
| 10 | [Calibre-Web](https://github.com/janeczku/calibre-web) | Веб-интерфейс для библиотеки Calibre. OPDS, онлайн-чтение | Self | ⭐ | ✅ | Kavita |

---

## 14. Базы данных

> Реляционные, документные, key-value, time-series, векторные базы данных.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [PostgreSQL](https://www.postgresql.org/) | Самая продвинутая open-source RDBMS. JSON, full-text search, extensions, хранимые процедуры | Self/Corp | ⭐⭐ | ✅ | MySQL, MariaDB |
| 2 | [Redis](https://redis.io/) | In-memory key-value. Кеш, сессии, очереди, pub/sub. Стандарт де-факто | Self/Corp | ⭐ | ✅ | Valkey, DragonflyDB |
| 3 | [MySQL](https://www.mysql.com/) | Самая известная RDBMS. Oracle. Огромная экосистема, веб-стандарт | Self/Corp | ⭐⭐ | ✅ | MariaDB, PostgreSQL |
| 4 | [MariaDB](https://mariadb.org/) | Fork MySQL. Полная совместимость + дополнительные движки. Рекомендуется вместо MySQL | Self/Corp | ⭐⭐ | ✅ | MySQL |
| 5 | [MongoDB](https://www.mongodb.com/) | Document database. JSON-документы, гибкая схема, horizontal scaling | Self/Corp | ⭐⭐ | ✅ | CouchDB, FerretDB |
| 6 | [ClickHouse](https://clickhouse.com/) | Columnar OLAP-база. Аналитические запросы по миллиардам строк за секунды | Corp | ⭐⭐⭐ | ✅ | Apache Druid |
| 7 | [Valkey](https://valkey.io/) | Community fork Redis (после смены лицензии). Linux Foundation. Drop-in замена | Self/Corp | ⭐ | ✅ | Redis, DragonflyDB |
| 8 | [DragonflyDB](https://www.dragonflydb.io/) | Redis-совместимый in-memory store на C++. В 25x быстрее Redis на одном узле | Corp | ⭐ | ✅ | Redis, Valkey |
| 9 | [TimescaleDB](https://www.timescale.com/) | PostgreSQL extension для time-series. SQL + время + комрессия | Self/Corp | ⭐⭐ | ✅ | InfluxDB |
| 10 | [InfluxDB](https://www.influxdata.com/) | Time-series database. IoT, метрики, Flux query language | Self/Corp | ⭐⭐ | ✅ | TimescaleDB |
| 11 | [CockroachDB](https://www.cockroachlabs.com/) | Distributed SQL. PostgreSQL-совместимый, горизонтально масштабируемый, geographically distributed | Corp | ⭐⭐⭐ | ✅ | YugabyteDB |
| 12 | [SQLite](https://www.sqlite.org/) | Встраиваемая SQL-БД в одном файле. Для маленьких приложений, dev-окружений | Self | ⭐ | ❌ | — |
| 13 | [SurrealDB](https://surrealdb.com/) | Multi-model: SQL + документы + граф. Один движок для всего. Rust | Self/Corp | ⭐⭐ | ✅ | FaunaDB |
| 14 | [PGBouncer](https://www.pgbouncer.org/) | Connection pooler для PostgreSQL. Обязателен при высоком числе подключений | Corp | ⭐⭐ | ✅ | pgpool-II |
| 15 | [pgAdmin](https://www.pgadmin.org/) | GUI для PostgreSQL. Веб или десктоп | Self/Corp | ⭐ | ✅ | DBeaver |
| 16 | [Redis Commander](https://github.com/joeferner/redis-commander) | Веб-UI для Redis | Self | ⭐ | ✅ | RedisInsight |
| 17 | [Qdrant](https://qdrant.tech/) | Vector database для AI. Semantic search, embeddings, RAG-системы | Corp | ⭐⭐ | ✅ | Chroma, Weaviate |
| 18 | [Chroma](https://www.trychroma.com/) | Простая embedding database для AI-приложений. Часто используется в LangChain | Self | ⭐ | ✅ | Qdrant |

---

## 15. Очереди и брокеры сообщений

> Асинхронная обработка задач, event streaming, межсервисная коммуникация.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [RabbitMQ](https://www.rabbitmq.com/) | AMQP брокер. Сложная маршрутизация, DLQ, fanout, topic. Стандарт для задачных очередей | Self/Corp | ⭐⭐ | ✅ | Redis Streams, NATS |
| 2 | [Apache Kafka](https://kafka.apache.org/) | Event streaming платформа. Постоянный лог, огромный throughput, replay. Стандарт в BigData | Corp | ⭐⭐⭐ | ✅ | Redpanda, Pulsar |
| 3 | [NATS](https://nats.io/) | Лёгкий, ультра-быстрый брокер. Pub/sub, queue groups, JetStream для persistence | Corp | ⭐⭐ | ✅ | RabbitMQ |
| 4 | [Redpanda](https://redpanda.com/) | Kafka-совместимый брокер на C++. В 10x быстрее, без JVM, проще в эксплуатации | Corp | ⭐⭐ | ✅ | Kafka |
| 5 | [Apache Pulsar](https://pulsar.apache.org/) | Messaging + streaming. Многоарендная, geo-replication из коробки | Corp | ⭐⭐⭐ | ✅ | Kafka |
| 6 | [Temporal](https://temporal.io/) | Workflow orchestration. Надёжное выполнение long-running бизнес-процессов | Corp | ⭐⭐⭐ | ✅ | Airflow, Conductor |
| 7 | [Celery](https://docs.celeryq.dev/) | Task queue для Python. RabbitMQ или Redis как брокер. Стандарт в Django/Flask | Self/Corp | ⭐⭐ | ✅ | RQ, Dramatiq |
| 8 | [NSQ](https://nsq.io/) | Distributed real-time messaging. Простой, без master-узлов. От команды Bitly | Corp | ⭐⭐ | ✅ | NATS |
| 9 | [ZeroMQ](https://zeromq.org/) | Библиотека для создания брокеров. Встраивается в приложение, без отдельного сервера | Corp | ⭐⭐⭐ | ❌ | NATS |
| 10 | [ActiveMQ](https://activemq.apache.org/) | JMS-совместимый брокер от Apache. Популярен в Java enterprise | Corp | ⭐⭐⭐ | ✅ | RabbitMQ |

---

## 16. Backup и восстановление

> Резервное копирование данных, дедупликация, шифрование, snapshot'ы.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Restic](https://restic.net/) | Современный backup. Дедупликация, шифрование, 15+ бэкендов (S3, SFTP, B2). Рекомендуется | Self/Corp | ⭐ | ✅ | BorgBackup, Kopia |
| 2 | [BorgBackup](https://www.borgbackup.org/) | Максимальная компрессия и дедупликация. Чуть сложнее Restic, но меньше места | Self | ⭐⭐ | ✅ | Restic |
| 3 | [Kopia](https://kopia.io/) | Современный backup с GUI и CLI. S3, Google Drive, Azure. Хороший веб-UI | Self | ⭐ | ✅ | Restic |
| 4 | [Duplicati](https://www.duplicati.com/) | Backup с веб-GUI. Подходит для не-технических пользователей. Много облачных бэкендов | Self | ⭐ | ✅ | Restic |
| 5 | [Rclone](https://rclone.org/) | Синхронизация/бэкап в 70+ облаков. Не дедуплицирует, но незаменим для cloud → cloud | Self/Corp | ⭐ | ✅ | rsync |
| 6 | [rsync](https://rsync.samba.org/) | Классика инкрементального копирования. Встроен в Linux. Основа тысяч backup-скриптов | Self/Corp | ⭐ | ❌ | rclone |
| 7 | [Velero](https://velero.io/) | Backup для Kubernetes. Сохраняет k8s ресурсы и PV. S3, GCS, Azure | Corp | ⭐⭐ | ✅ | K8up |
| 8 | [Proxmox Backup Server](https://www.proxmox.com/en/proxmox-backup-server) | Дедуплицированный backup VM/LXC для Proxmox. Встроен в экосистему Proxmox | Self/Corp | ⭐⭐ | ❌ | Bacula |
| 9 | [UrBackup](https://www.urbackup.org/) | Image + file backup для Windows/Linux. Веб-UI, клиент-серверная архитектура | Corp | ⭐⭐ | ✅ | Bacula |
| 10 | [Bacula](https://www.bacula.org/) | Enterprise backup. Ленточные библиотеки, сеть клиентов, многоуровневые стратегии | Corp | ⭐⭐⭐ | ✅ | Amanda |
| 11 | [Amanda](http://www.amanda.org/) | Ветеран backup-систем (1991). Ленты, сеть, централизованное управление | Corp | ⭐⭐⭐ | ❌ | Bacula |
| 12 | [Veeam](https://www.veeam.com/) | Коммерческий стандарт для VM backup. VMware, Hyper-V, AWS/Azure интеграция | Corp | ⭐⭐ | ❌ | Proxmox BS |

---

## 17. Git-хостинг

> Self-hosted аналоги GitHub для хранения кода, code review, Issue Tracker.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Gitea](https://about.gitea.com/) | Лёгкий self-hosted GitHub. Go, работает на Raspberry Pi. Actions совместимы с GitHub Actions | Self/Corp | ⭐ | ✅ | Forgejo, Gogs |
| 2 | [Forgejo](https://forgejo.org/) | Community fork Gitea. Более открытое управление, Codeberg за ним. API-совместим | Self/Corp | ⭐ | ✅ | Gitea |
| 3 | [GitLab CE](https://about.gitlab.com/install/) | Полная DevOps-платформа: Git + CI/CD + Registry + SAST + много другого. Тяжёлый | Corp | ⭐⭐⭐ | ✅ | Gitea |
| 4 | [Gogs](https://gogs.io/) | Прародитель Gitea. Ещё легче, но меньше функций. Для очень слабого железа | Self | ⭐ | ✅ | Gitea |
| 5 | [Sourcehut](https://sourcehut.org/) | Минималистичная платформа. Email-driven workflow. Для пуристов | Self | ⭐⭐⭐ | ✅ | Gitea |
| 6 | [GitHub](https://github.com/) | SaaS, де-факто стандарт. Actions, Copilot, огромное комьюнити | Corp | ⭐ | ❌ | GitLab |
| 7 | [GitLab.com](https://gitlab.com/) | SaaS-версия GitLab. CI/CD, Pages, Registry | Corp | ⭐ | ❌ | GitHub |
| 8 | [Bitbucket](https://bitbucket.org/) | Atlassian Git хостинг. Хорошо интегрируется с Jira | Corp | ⭐ | ❌ | GitHub |

---

## 18. CI/CD

> Непрерывная интеграция и доставка, автоматизация сборки и деплоя.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [GitHub Actions](https://github.com/features/actions) | SaaS CI/CD, встроен в GitHub. YAML pipelines, огромный marketplace. Стандарт для open-source | Corp | ⭐ | ❌ | GitLab CI |
| 2 | [GitLab CI/CD](https://docs.gitlab.com/ee/ci/) | Встроенный CI в GitLab. Auto DevOps, container scanning, Review Apps | Corp | ⭐⭐ | ✅ | GitHub Actions |
| 3 | [Jenkins](https://www.jenkins.io/) | Ветеран CI (2004). Тысячи плагинов, поддерживает любые языки/платформы. Сложен в поддержке | Corp | ⭐⭐⭐ | ✅ | Woodpecker, TeamCity |
| 4 | [Woodpecker CI](https://woodpecker-ci.org/) | Лёгкий self-hosted CI/CD. Fork Drone, идеален для Gitea/Forgejo. <50MB RAM | Self/Corp | ⭐ | ✅ | Drone, Jenkins |
| 5 | [Drone CI](https://www.drone.io/) | Container-native CI. YAML pipelines, Gitea интеграция | Self/Corp | ⭐⭐ | ✅ | Woodpecker |
| 6 | [Tekton](https://tekton.dev/) | Kubernetes-native CI/CD. Очень гибкий, компонентный, CNCF-проект | Corp | ⭐⭐⭐ | ✅ | Argo Workflows |
| 7 | [Argo Workflows](https://argoproj.github.io/workflows/) | Kubernetes workflow engine. DAG пайплайны, популярен в ML/data pipelines | Corp | ⭐⭐⭐ | ✅ | Tekton |
| 8 | [ArgoCD](https://argoproj.github.io/cd/) | GitOps для Kubernetes. Синхронизирует кластер с Git-репозиторием | Corp | ⭐⭐ | ✅ | Flux CD |
| 9 | [Flux CD](https://fluxcd.io/) | GitOps оператор для k8s. CNCF graduated. Конкурирует с ArgoCD | Corp | ⭐⭐⭐ | ✅ | ArgoCD |
| 10 | [Concourse CI](https://concourse-ci.org/) | Pipeline-первичный CI. Визуальная схема пайплайна, всё является resource | Corp | ⭐⭐⭐ | ✅ | Jenkins |
| 11 | [TeamCity](https://www.jetbrains.com/teamcity/) | Commercial CI от JetBrains. Отличный UI, build chains, free tier | Corp | ⭐⭐ | ✅ | Jenkins |
| 12 | [Buildkite](https://buildkite.com/) | Гибридный CI: UI в облаке, агенты у тебя. Быстрый, масштабируемый | Corp | ⭐⭐ | ✅ | CircleCI |

---

## 19. Контейнеры и оркестрация

> Docker, Kubernetes и всё вокруг них.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Docker](https://www.docker.com/) | Стандарт контейнеризации. containerd under the hood. Незаменим | Self/Corp | ⭐ | ❌ | Podman |
| 2 | [Docker Compose](https://docs.docker.com/compose/) | Оркестрация нескольких контейнеров через YAML. Стандарт для self-hosted | Self/Corp | ⭐ | ❌ | Podman Compose |
| 3 | [Podman](https://podman.io/) | Rootless, daemonless альтернатива Docker. Совместим с Dockerfile | Self/Corp | ⭐⭐ | ❌ | Docker |
| 4 | [Kubernetes](https://kubernetes.io/) | Оркестрация контейнеров в production. Самовосстановление, scaling, rolling updates | Corp | ⭐⭐⭐ | ❌ | k3s |
| 5 | [k3s](https://k3s.io/) | Лёгкий Kubernetes от Rancher. Raspberry Pi, edge, homelab. Бинарник <100MB | Self/Corp | ⭐⭐ | ❌ | k0s, MicroK8s |
| 6 | [k0s](https://k0sproject.io/) | Kubernetes в одном бинарнике. Без зависимостей, edge и homelab | Self/Corp | ⭐⭐ | ❌ | k3s |
| 7 | [MicroK8s](https://microk8s.io/) | Kubernetes от Canonical. snap-пакет, встроенные аддоны | Self/Corp | ⭐⭐ | ❌ | k3s |
| 8 | [Portainer](https://www.portainer.io/) | GUI для Docker и k8s. Управляешь контейнерами мышкой. Популярен в homelab | Self/Corp | ⭐ | ✅ | Dockge, Rancher |
| 9 | [Dockge](https://dockge.kuma.pet/) | Управление docker-compose стеками через UI. Свежий, минималистичный | Self | ⭐ | ✅ | Portainer |
| 10 | [Rancher](https://www.rancher.com/) | Enterprise Kubernetes management. Multi-cluster, policy, мониторинг | Corp | ⭐⭐⭐ | ✅ | Portainer |
| 11 | [Watchtower](https://containrrr.dev/watchtower/) | Автообновление Docker-образов. Следит за registry, перезапускает при новой версии | Self | ⭐ | ✅ | Diun |
| 12 | [ctop](https://ctop.sh/) | top-подобный UI для контейнеров. Метрики в реальном времени в терминале | Self | ⭐ | ✅ | lazydocker |

---

## 20. Infrastructure as Code

> Декларативное управление инфраструктурой, конфигурация серверов.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Ansible](https://www.ansible.com/) | Agentless конфигурация через SSH. YAML playbooks. Самый популярный в DevOps | Self/Corp | ⭐⭐ | ✅ | Puppet, Chef |
| 2 | [Terraform](https://www.terraform.io/) | IaC для облачных провайдеров. HCL язык, plan → apply. Стандарт де-факто | Corp | ⭐⭐ | ✅ | OpenTofu, Pulumi |
| 3 | [OpenTofu](https://opentofu.org/) | Fork Terraform под Linux Foundation. API-совместим, открытая лицензия | Corp | ⭐⭐ | ✅ | Terraform |
| 4 | [Pulumi](https://www.pulumi.com/) | IaC на реальных языках: Python, Go, TypeScript, C#. Мощнее HCL | Corp | ⭐⭐⭐ | ✅ | Terraform |
| 5 | [Puppet](https://www.puppet.com/) | Агентная конфигурация. DSL-язык, pull-model. Много в enterprise банках | Corp | ⭐⭐⭐ | ✅ | Chef, Ansible |
| 6 | [Chef](https://www.chef.io/) | Ruby DSL конфигурация. Cookbook-модель. Популярен в AWS-экосистеме | Corp | ⭐⭐⭐ | ✅ | Puppet |
| 7 | [SaltStack](https://saltproject.io/) | Гибкий: агентный и agentless. Быстрый event-driven. Менее популярен чем Ansible | Corp | ⭐⭐⭐ | ✅ | Ansible |
| 8 | [Packer](https://www.packer.io/) | Создание машинных образов (AMI, QCOW2, Docker). В паре с Terraform | Corp | ⭐⭐ | ✅ | — |
| 9 | [Vagrant](https://www.vagrantup.com/) | Управление VM для локальной разработки. Vagrantfile = воспроизводимая среда | Self | ⭐ | ❌ | Docker Dev Environments |
| 10 | [Crossplane](https://www.crossplane.io/) | Kubernetes-native IaC. Управляет облачными ресурсами как k8s объектами | Corp | ⭐⭐⭐ | ✅ | Terraform |

---

## 21. Управление серверами и панели

> Веб-панели администрирования хостинга, VPS, игровых серверов.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Cockpit](https://cockpit-project.org/) | Веб-интерфейс для Linux. Метрики, сервисы, сеть, хранилище, терминал. Без агентов | Self/Corp | ⭐ | ❌ | Webmin |
| 2 | [Webmin](https://webmin.com/) | Классическая веб-панель Unix-администрирования. Всё в одном месте | Self | ⭐ | ✅ | Cockpit |
| 3 | [Virtualmin](https://www.virtualmin.com/) | Хостинг-панель на основе Webmin. Управление доменами, сайтами, почтой | Self | ⭐⭐ | ❌ | ISPConfig |
| 4 | [ISPConfig](https://www.ispconfig.org/) | Multi-server хостинг-панель. DNS, почта, сайты, SSL. Популярна у VPS-хостеров | Corp | ⭐⭐ | ❌ | HestiaCP |
| 5 | [HestiaCP](https://hestiacp.com/) | Лёгкая хостинг-панель. Fork VestaCP. Nginx + Apache, DKIM, бэкапы | Self | ⭐ | ❌ | ISPConfig |
| 6 | [CyberPanel](https://cyberpanel.net/) | OpenLiteSpeed хостинг-панель. Быстрее Nginx для PHP-сайтов | Self | ⭐⭐ | ❌ | HestiaCP |
| 7 | [Coolify](https://coolify.io/) | Self-hosted Heroku/Vercel/Netlify. Деплой приложений в Docker одной командой | Self | ⭐ | ✅ | Caprover |
| 8 | [Caprover](https://caprover.com/) | Self-hosted PaaS. Docker Swarm, автодеплой из Git, встроенный proxy | Self | ⭐⭐ | ✅ | Coolify |
| 9 | [Pterodactyl](https://pterodactyl.io/) | Панель для игровых серверов. Minecraft, CS, Valheim и т.д. в Docker | Self | ⭐⭐ | ✅ | — |
| 10 | [RunCloud](https://runcloud.io/) | Managed server panel для облачных VPS. Настраивает Nginx, PHP, SSL | Corp | ⭐ | ❌ | Ploi |

---

## 22. Домашние дашборды (Homepage)

> Стартовые страницы для self-hosted сервисов — красиво, удобно, с виджетами.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Homepage](https://gethomepage.dev/) | Современный homelab dashboard. YAML, 100+ виджетов, очень активная разработка | Self | ⭐ | ✅ | Homarr, Dashy |
| 2 | [Homarr](https://homarr.dev/) | Виджетный дашборд. Интерактивные блоки: Sonarr, Radarr, Docker, торренты | Self | ⭐ | ✅ | Dashy |
| 3 | [Dashy](https://dashy.to/) | Мощный конфигурируемый dashboard. 50+ виджетов, темы, статус-чеки | Self | ⭐ | ✅ | Homer |
| 4 | [Homer](https://github.com/bastienwirths/homer) | Простейший статичный dashboard. YAML + иконки. Минимализм | Self | ⭐ | ✅ | Flame |
| 5 | [Flame](https://github.com/pawelmalak/flame) | Красивый стартовый экран. Закладки + встроенный поиск | Self | ⭐ | ✅ | Homer |
| 6 | [Heimdall](https://heimdall.site/) | Приложение-лаунчер. Красивые тайлы, метаданные сайтов | Self | ⭐ | ✅ | Homer |
| 7 | [Organizr](https://github.com/causefx/Organizr) | Табы + аутентификация + интеграция с *arr-стеком | Self | ⭐⭐ | ✅ | — |
| 8 | [Glance](https://github.com/glanceapp/glance) | Новый минималистичный dashboard (2024). RSS, GitHub, reddit, погода | Self | ⭐ | ✅ | Dashy |

---

## 23. Домашняя автоматизация

> Управление умным домом, IoT-устройствами, автоматизации.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Home Assistant](https://www.home-assistant.io/) | Самая популярная open-source платформа умного дома. 3000+ интеграций | Self | ⭐⭐ | ✅ | OpenHAB |
| 2 | [Node-RED](https://nodered.org/) | Визуальное программирование потоков данных. Автоматизации без кода. Часто рядом с HA | Self | ⭐ | ✅ | n8n |
| 3 | [Mosquitto](https://mosquitto.org/) | MQTT брокер от Eclipse. Стандарт для IoT-устройств | Self | ⭐ | ✅ | EMQX |
| 4 | [Zigbee2MQTT](https://www.zigbee2mqtt.io/) | Подключает Zigbee-устройства к MQTT без проприетарных хабов | Self | ⭐⭐ | ✅ | ZHA |
| 5 | [ESPHome](https://esphome.io/) | Прошивка для ESP8266/ESP32. YAML-конфиг, интеграция с HA | Self | ⭐⭐ | ✅ | Tasmota |
| 6 | [Tasmota](https://tasmota.github.io/) | Альтернативная прошивка для Sonoff/ESP устройств. MQTT, веб-UI | Self | ⭐⭐ | ❌ | ESPHome |
| 7 | [OpenHAB](https://www.openhab.org/) | Зрелая платформа умного дома на Java. Более корпоративная, чем HA | Self | ⭐⭐⭐ | ✅ | Home Assistant |
| 8 | [Domoticz](https://www.domoticz.com/) | Лёгкий home automation. Работает на Raspberry Pi A+. Меньше ресурсов | Self | ⭐⭐ | ✅ | Home Assistant |
| 9 | [EMQX](https://www.emqx.io/) | Enterprise MQTT брокер. Миллионы подключений, кластеризация | Corp | ⭐⭐⭐ | ✅ | Mosquitto |
| 10 | [n8n](https://n8n.io/) | Self-hosted Zapier. 400+ интеграций, workflow автоматизация | Self | ⭐ | ✅ | Node-RED |

---

## 24. Документация и вики

> Базы знаний, техническая документация, внутренние вики.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Wiki.js](https://js.wiki/) | Современная self-hosted вики. Markdown, Git-бэкенд, красивый UI | Self/Corp | ⭐ | ✅ | BookStack |
| 2 | [BookStack](https://www.bookstackapp.com/) | Иерархическая вики: книга → раздел → страница. WYSIWYG, роли | Self/Corp | ⭐ | ✅ | Wiki.js |
| 3 | [Outline](https://www.getoutline.com/) | Self-hosted Notion-like. Markdown, вложения, комментарии. Slack/Google auth | Corp | ⭐⭐ | ✅ | Notion |
| 4 | [Docusaurus](https://docusaurus.io/) | Генератор документации от Meta. React, Markdown, versioning, i18n | Self/Corp | ⭐⭐ | ✅ | MkDocs |
| 5 | [MkDocs](https://www.mkdocs.org/) | Static site generator для документации. Material тема — один из лучших UI | Self/Corp | ⭐ | ✅ | Docusaurus |
| 6 | [Obsidian](https://obsidian.md/) | Личная база знаний. Локальные файлы, граф связей, плагины. Не self-hosted | Self | ⭐ | ❌ | Logseq |
| 7 | [Docmost](https://docmost.com/) | Новая self-hosted Notion-альтернатива (2024). Совместная работа, Notion-like блоки | Self/Corp | ⭐ | ✅ | Outline |
| 8 | [Hedgedoc](https://hedgedoc.org/) | Совместное редактирование Markdown в реальном времени | Self | ⭐ | ✅ | Etherpad |
| 9 | [Logseq](https://logseq.com/) | Граф-based база знаний. Локальные файлы, дневник, bidirectional links | Self | ⭐ | ❌ | Obsidian |
| 10 | [AnyType](https://anytype.io/) | Self-hosted Notion с E2E шифрованием. P2P синхронизация | Self | ⭐⭐ | ❌ | Notion |
| 11 | [Slab](https://slab.com/) | Командная база знаний, SaaS. Популярен в tech-стартапах | Corp | ⭐ | ❌ | Notion, Confluence |
| 12 | [Confluence](https://www.atlassian.com/software/confluence) | Корпоративная вики от Atlassian. Data Center версия — self-hosted | Corp | ⭐⭐ | ✅ | Outline |

---

## 25. Проект-менеджмент и тикеты

> Трекеры задач, kanban-доски, agile-инструменты.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Plane](https://plane.so/) | Self-hosted Linear. Спринты, Issues, Cycles. Активно развивается | Self/Corp | ⭐ | ✅ | Linear, Jira |
| 2 | [Linear](https://linear.app/) | SaaS, стандарт в tech-стартапах. Быстрый, keyboard-first | Corp | ⭐ | ❌ | Jira |
| 3 | [Jira](https://www.atlassian.com/software/jira) | Корпоративный стандарт. Огромные возможности, сложный UX | Corp | ⭐⭐ | ❌ | Plane |
| 4 | [Redmine](https://www.redmine.org/) | Self-hosted трекер задач. Gantt, wiki, time tracking. Стар, но надёжен | Corp | ⭐⭐ | ✅ | GitLab Issues |
| 5 | [Taiga](https://www.taiga.io/) | Agile self-hosted. Scrum + Kanban, эпики, user stories | Self/Corp | ⭐⭐ | ✅ | Plane |
| 6 | [Wekan](https://wekan.github.io/) | Open-source Trello. Kanban доски, карточки | Self | ⭐ | ✅ | Planka |
| 7 | [Planka](https://planka.app/) | Быстрый open-source Trello. React + PostgreSQL. Минимализм | Self | ⭐ | ✅ | Wekan |
| 8 | [Focalboard](https://www.focalboard.com/) | Open-source Trello/Notion boards от Mattermost | Self | ⭐ | ✅ | Wekan |
| 9 | [Leantime](https://leantime.io/) | Всё-в-одном для малых команд: задачи, идеи, цели, ретро | Self | ⭐⭐ | ✅ | Plane |
| 10 | [YouTrack](https://www.jetbrains.com/youtrack/) | JetBrains трекер. IDE интеграции, agile-отчёты, free для 10 пользователей | Corp | ⭐⭐ | ✅ | Jira |

---

## 26. Коммуникации и чаты

> Корпоративные мессенджеры, видеоконференции.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Mattermost](https://mattermost.com/) | Self-hosted Slack. Каналы, треды, интеграции, open-source | Self/Corp | ⭐⭐ | ✅ | Rocket.Chat |
| 2 | [Rocket.Chat](https://www.rocket.chat/) | Self-hosted корпоративный мессенджер. LiveChat, видео, боты | Self/Corp | ⭐⭐ | ✅ | Mattermost |
| 3 | [Matrix / Element](https://matrix.org/) | Децентрализованный протокол + Element клиент. Федерация, E2E шифрование | Self | ⭐⭐ | ✅ | Signal |
| 4 | [Zulip](https://zulip.com/) | Тематические треды вместо каналов. Продуктивен при большом трафике | Self/Corp | ⭐⭐ | ✅ | Mattermost |
| 5 | [Jitsi Meet](https://jitsi.org/) | Self-hosted Zoom. Видеоконференции без аккаунта, WebRTC | Self/Corp | ⭐⭐ | ✅ | BigBlueButton |
| 6 | [BigBlueButton](https://bigbluebutton.org/) | Self-hosted платформа для онлайн-обучения. Whiteboard, breakout rooms | Corp | ⭐⭐⭐ | ✅ | Jitsi |
| 7 | [Slack](https://slack.com/) | SaaS-стандарт корпоративных чатов. Огромный marketplace интеграций | Corp | ⭐ | ❌ | Mattermost |
| 8 | [Ntfy](https://ntfy.sh/) | Push-уведомления в Telegram-стиле. Self-hosted, HTTP pub/sub | Self | ⭐ | ✅ | Gotify |

---

## 27. Dev-инструменты

> Инструменты для разработки: локальные замены облаков, API-тестирование, регистри.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [MinIO](https://min.io/) | S3-совместимый object storage. Локальная замена AWS S3 для dev/staging | Self/Corp | ⭐ | ✅ | Ceph, SeaweedFS |
| 2 | [LocalStack](https://localstack.cloud/) | Эмулятор AWS в Docker. S3, SQS, DynamoDB, Lambda локально — без аккаунта AWS | Self | ⭐ | ✅ | — |
| 3 | [Mailpit](https://github.com/axllent/mailpit) | SMTP catch-all + веб-UI для просмотра письм при разработке. Замена Mailhog | Self | ⭐ | ✅ | Mailhog |
| 4 | [Harbor](https://goharbor.io/) | Enterprise container registry. Сканирование уязвимостей, роли, репликация | Corp | ⭐⭐ | ✅ | GitLab Registry |
| 5 | [Verdaccio](https://verdaccio.org/) | Private npm registry. Проксирует npmjs.org + приватные пакеты | Self/Corp | ⭐ | ✅ | Nexus |
| 6 | [Nexus Repository](https://www.sonatype.com/products/sonatype-nexus-repository) | Universal artifact repository: npm, Maven, Docker, PyPI, NuGet | Corp | ⭐⭐⭐ | ✅ | JFrog Artifactory |
| 7 | [SonarQube](https://www.sonarsource.com/products/sonarqube/) | Статический анализ кода. Поиск багов, уязвимостей, code smell. CI интеграция | Corp | ⭐⭐ | ✅ | CodeClimate |
| 8 | [code-server](https://github.com/coder/code-server) | VS Code в браузере. Разрабатывать с любого устройства на своём сервере | Self | ⭐ | ✅ | Gitpod |
| 9 | [Coder](https://coder.com/) | Cloud development environments на своей инфраструктуре. Kubernetes + Docker | Corp | ⭐⭐⭐ | ✅ | GitHub Codespaces |
| 10 | [Hoppscotch](https://hoppscotch.io/) | Open-source Postman. API тестирование в браузере или self-hosted | Self | ⭐ | ✅ | Postman |
| 11 | [Swagger UI](https://swagger.io/tools/swagger-ui/) | Интерактивная документация OpenAPI. Встраивается в любой проект | Self/Corp | ⭐ | ✅ | Redoc |
| 12 | [Gitpod](https://www.gitpod.io/) | Cloud IDE. Контейнер-рабочее место за секунды из Git | Corp | ⭐ | ✅ | code-server |
| 13 | [Memos](https://usememos.com/) | Self-hosted заметки в стиле Twitter/microblog. Markdown, теги | Self | ⭐ | ✅ | Standard Notes |
| 14 | [Drawio / draw.io](https://www.drawio.com/) | Диаграммы: архитектурные схемы, ER, flowchart. Self-hosted версия есть | Self/Corp | ⭐ | ✅ | Excalidraw |
| 15 | [Excalidraw](https://excalidraw.com/) | Схемы в стиле «нарисованных вручную». Self-hosted, E2E шифрование | Self | ⭐ | ✅ | draw.io |

---

## 28. Аналитика и веб-трекинг

> Privacy-friendly аналитика сайтов, без передачи данных Google.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Matomo](https://matomo.org/) | Self-hosted Google Analytics. Полная аналитика, GDPR, без самплирования | Self/Corp | ⭐⭐ | ✅ | Plausible |
| 2 | [Plausible](https://plausible.io/) | Лёгкая privacy-first аналитика. <1KB script. Self-hosted или SaaS | Self/Corp | ⭐ | ✅ | Umami |
| 3 | [Umami](https://umami.is/) | Open-source, простой, быстрый. PostgreSQL/MySQL | Self | ⭐ | ✅ | Plausible |
| 4 | [PostHog](https://posthog.com/) | Product analytics + session replay + feature flags + A/B тесты. Self-hosted | Self/Corp | ⭐⭐ | ✅ | Mixpanel |
| 5 | [Ackee](https://ackee.electerious.com/) | Минималистичная аналитика. GraphQL API | Self | ⭐ | ✅ | Umami |
| 6 | [Countly](https://countly.com/) | Mobile + web аналитика. Self-hosted enterprise-grade | Corp | ⭐⭐⭐ | ✅ | Matomo |

---

## 29. IPAM, CMDB и сетевые инструменты

> Учёт IP-адресов, конфигурации оборудования, инвентаризация.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [NetBox](https://netboxlabs.com/) | DCIM + IPAM. Стойки, устройства, кабели, IP-адреса, VLAN. Стандарт для дата-центров | Corp | ⭐⭐ | ✅ | phpIPAM |
| 2 | [phpIPAM](https://phpipam.net/) | IP address management. Сети, VLAN, суbnets. Проще NetBox | Self/Corp | ⭐⭐ | ✅ | NetBox |
| 3 | [LibreNMS](https://www.librenms.org/) | Автообнаружение и мониторинг сетевых устройств по SNMP | Corp | ⭐⭐ | ✅ | Zabbix |
| 4 | [Oxidized](https://github.com/ytti/oxidized) | Резервное копирование конфигов сетевых устройств (Cisco, Juniper и т.д.) | Corp | ⭐⭐ | ✅ | RANCID |
| 5 | [Smokeping](https://oss.oetiker.ch/smokeping/) | Latency/packet loss мониторинг от A к B. Красивые RRD-графики | Corp | ⭐⭐ | ✅ | — |
| 6 | [IPAM (Windows RSAT)](https://docs.microsoft.com/windows-server/networking/technologies/ipam/) | Windows Server IPAM. Встроен в Server Manager | Corp | ⭐⭐ | ❌ | NetBox |
| 7 | [Netdata](https://www.netdata.cloud/) | Включает network stats без конфигурации | Self | ⭐ | ✅ | — |
| 8 | [Wireshark](https://www.wireshark.org/) | Захват и анализ сетевых пакетов. Незаменим при диагностике | Self/Corp | ⭐⭐ | ❌ | tcpdump |
| 9 | [Nmap](https://nmap.org/) | Сканирование сети: хосты, порты, сервисы, ОС | Self/Corp | ⭐ | ✅ | Masscan |
| 10 | [Masscan](https://github.com/robertdavidgraham/masscan) | Самый быстрый port scanner. Весь интернет за 6 минут | Corp | ⭐⭐ | ✅ | Nmap |

---

## 30. Виртуализация и гипервизоры

> Платформы для создания и управления виртуальными машинами.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Proxmox VE](https://www.proxmox.com/) | KVM + LXC в одной панели. Бесплатный, отличный UI. Стандарт для homelab | Self/Corp | ⭐⭐ | ❌ | VMware ESXi |
| 2 | [VMware ESXi](https://www.vmware.com/products/esxi-and-esx.html) | Промышленный гипервизор от Broadcom. Был стандартом enterprise, сейчас дорожает | Corp | ⭐⭐⭐ | ❌ | Proxmox VE |
| 3 | [oVirt](https://www.ovirt.org/) | Open-source enterprise виртуализация на KVM. От Red Hat | Corp | ⭐⭐⭐ | ❌ | Proxmox VE |
| 4 | [XCP-ng](https://xcp-ng.org/) | Open-source Xenserver. Работает в паре с Xen Orchestra | Self/Corp | ⭐⭐ | ❌ | Proxmox VE |
| 5 | [VirtualBox](https://www.virtualbox.org/) | Десктопная виртуализация для разработки. Кросс-платформа | Self | ⭐ | ❌ | VMware Workstation |
| 6 | [QEMU/KVM](https://www.qemu.org/) | Основа Linux-виртуализации. Proxmox использует его под капотом | Corp | ⭐⭐⭐ | ❌ | — |
| 7 | [libvirt + virt-manager](https://libvirt.org/) | GUI для KVM/QEMU виртуальных машин на Linux десктопе | Self | ⭐⭐ | ❌ | VirtualBox |
| 8 | [Incus](https://linuxcontainers.org/incus/) | Система для LXC/LXD контейнеров и VM. Fork LXD от Canonical | Self/Corp | ⭐⭐ | ❌ | LXD |

---

## Итог: Быстрый выбор по задаче

| Задача | Рекомендация для начала |
|---|---|
| Подключиться к домашнему серверу из интернета | Tailscale |
| HTTPS для своего сервиса | Caddy |
| Блокировка рекламы в сети | AdGuard Home |
| Мониторинг серверов | Prometheus + Grafana или Netdata |
| Смотреть логи | Grafana Loki + Promtail |
| Мониторинг доступности | Uptime Kuma |
| SSO для своих сервисов | Authentik |
| Хранить пароли командой | Vaultwarden |
| Secrets в CI/CD | Infisical |
| Firewall на Ubuntu | UFW + CrowdSec |
| Своя почта | Mailcow |
| Синхронизация файлов | Syncthing |
| Backup данных | Restic + rclone |
| Стримить видео | Jellyfin |
| Self-hosted фото | Immich |
| Git-сервер | Gitea или Forgejo |
| CI/CD для Gitea | Woodpecker CI |
| Оркестрация контейнеров | k3s + Portainer |
| IaC | Ansible + OpenTofu |
| Управление VPS через UI | Cockpit |
| Dashboard для сервисов | Homepage |
| Умный дом | Home Assistant |
| Вики | Wiki.js или BookStack |
| Чат для команды | Mattermost |
| Задачи и трекер | Plane |
| Аналитика сайта | Plausible |
| Учёт IP-адресов | NetBox |
| Homelab гипервизор | Proxmox VE |

---

---

## 31. AI: Локальные LLM и инфраструктура

> Запуск языковых моделей на своём сервере. Без API-ключей, без передачи данных в облако, без стоимости per-token.  
> **Тренд 2025-2026**: Local LLM из экзотики стал нормой. Llama 3, Mistral, Qwen, DeepSeek — модели качества ChatGPT запускаются на обычном сервере с 16GB RAM.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Ollama](https://ollama.com/) | Самый популярный способ запустить LLM локально. `ollama run llama3` — и всё. REST API совместим с OpenAI. 100k+ GitHub stars | Self/Corp | ⭐ | ✅ | vLLM, llama.cpp |
| 2 | [Open WebUI](https://github.com/open-webui/open-webui) | ChatGPT-интерфейс для Ollama и любого OpenAI-совместимого API. RAG из файлов, история, пользователи, плагины | Self/Corp | ⭐ | ✅ | Lobe Chat, LibreChat |
| 3 | [vLLM](https://github.com/vllm-project/vllm) | Production inference engine. PagedAttention — 2-4x больше параллельных запросов vs Ollama. Для серверов с A100/H100 | Corp | ⭐⭐⭐ | ✅ | Ollama, TGI |
| 4 | [llama.cpp](https://github.com/ggerganov/llama.cpp) | C++ движок под капотом Ollama и LM Studio. Работает на CPU, ARM, Raspberry Pi. Максимальный контроль | Self | ⭐⭐⭐ | ✅ | Ollama |
| 5 | [LM Studio](https://lmstudio.ai/) | GUI для локального запуска LLM. Vulkan offloading — работает даже на встроенной графике. REST API сервер | Self | ⭐ | ❌ | Ollama + Open WebUI |
| 6 | [Text Generation WebUI](https://github.com/oobabooga/text-generation-webui) | Gradio-интерфейс для LLM. Поддерживает GPTQ, AWQ, GGUF, EXL2. Очень гибкий | Self | ⭐⭐ | ✅ | Open WebUI |
| 7 | [LocalAI](https://localai.io/) | Drop-in замена OpenAI API. Запускает LLM, Whisper, Stable Diffusion через единый endpoint | Self/Corp | ⭐⭐ | ✅ | Ollama |
| 8 | [TGI (Text Generation Inference)](https://github.com/huggingface/text-generation-inference) | Production LLM serving от Hugging Face. Быстрый, оптимизирован под трансформеры | Corp | ⭐⭐⭐ | ✅ | vLLM |
| 9 | [LibreChat](https://librechat.ai/) | Self-hosted мультиагентный чат. Подключает OpenAI, Anthropic, Ollama, Azure — всё в одном UI | Self/Corp | ⭐⭐ | ✅ | Open WebUI |
| 10 | [Lobe Chat](https://lobechat.com/) | Красивый self-hosted AI чат. Multi-provider, плагины, голос, vision. Активная разработка | Self | ⭐ | ✅ | LibreChat |
| 11 | [Stable Diffusion WebUI](https://github.com/AUTOMATIC1111/stable-diffusion-webui) | Генерация изображений локально. Для диаграмм, иллюстраций в документацию | Self | ⭐⭐ | ✅ | ComfyUI |
| 12 | [Whisper](https://github.com/openai/whisper) | Распознавание речи. Транскрибирование митингов, диктовка команд в терминал | Self | ⭐⭐ | ✅ | faster-whisper |

**Рекомендуемые модели для администратора (2026):**

| Модель | Размер | Для чего | Запуск |
|---|---|---|---|
| [Llama 3.3 70B](https://ollama.com/library/llama3.3) | 40GB | Умные ответы, анализ кода | `ollama run llama3.3` |
| [Qwen2.5-Coder 32B](https://ollama.com/library/qwen2.5-coder) | 19GB | Лучший для написания кода и скриптов | `ollama run qwen2.5-coder:32b` |
| [DeepSeek-R1 14B](https://ollama.com/library/deepseek-r1) | 9GB | Рассуждения, отладка, анализ | `ollama run deepseek-r1:14b` |
| [Mistral Nemo 12B](https://ollama.com/library/mistral-nemo) | 7GB | Быстрые ответы, классификация | `ollama run mistral-nemo` |
| [Phi-4 14B](https://ollama.com/library/phi4) | 9GB | Microsoft, малый размер — хорошее качество | `ollama run phi4` |
| [nomic-embed-text](https://ollama.com/library/nomic-embed-text) | 274MB | Embeddings для RAG | `ollama pull nomic-embed-text` |

---

## 32. AI: Coding Agents и ассистенты

> Инструменты, которые пишут код, конфиги, скрипты и документацию. В 2026 году это обязательный инструмент DevOps-инженера.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Тип |
|---|---|---|---|---|---|---|
| 1 | [Claude Code](https://claude.ai/claude-code) | CLI-агент от Anthropic. Читает весь репозиторий, пишет и запускает код автономно. Лучший для DevOps-задач | Self/Corp | ⭐ | ❌ | CLI |
| 2 | [GitHub Copilot](https://github.com/features/copilot) | Встроен в VS Code и JetBrains. Agent mode, PR review, CI/CD. Стандарт в корп-среде | Corp | ⭐ | ❌ | IDE |
| 3 | [Cursor](https://www.cursor.com/) | AI-native IDE на базе VS Code. Полный контекст кодовой базы, Tab completion, Composer | Corp | ⭐ | ❌ | IDE |
| 4 | [Continue](https://www.continue.dev/) | Open-source AI-ассистент для VS Code и JetBrains. Подключает любую модель — Ollama, Claude, OpenAI | Self/Corp | ⭐ | ❌ | IDE plugin |
| 5 | [Aider](https://aider.chat/) | CLI coding agent. Пишет код, делает коммиты прямо из терминала. Работает с локальными моделями | Self | ⭐⭐ | ✅ | CLI |
| 6 | [Cline](https://github.com/cline/cline) | VS Code агент с доступом к файловой системе, браузеру, терминалу. Open-source | Self/Corp | ⭐ | ❌ | IDE plugin |
| 7 | [OpenHands](https://github.com/All-Hands-AI/OpenHands) | Self-hosted coding agent (бывший OpenDevin). Автономно решает задачи в изолированном контейнере | Self/Corp | ⭐⭐ | ✅ | Web |
| 8 | [Windsurf](https://codeium.com/windsurf) | AI IDE от Codeium. Cascade — agent с памятью о проекте | Corp | ⭐ | ❌ | IDE |
| 9 | [GitLab Duo](https://about.gitlab.com/gitlab-duo/) | AI-слой в GitLab. Code review, security scan, CI/CD assist, chat в MR | Corp | ⭐⭐ | ❌ | SaaS/Self |
| 10 | [Qwen Code](https://github.com/QwenLM/qwen-code) | CLI coding agent на базе Qwen модели. Открытый, работает локально | Self | ⭐⭐ | ✅ | CLI |
| 11 | [Gemini CLI](https://github.com/google-gemini/gemini-cli) | CLI агент от Google. Gemini 2.5 Pro, бесплатный tier, работа с файлами | Self/Corp | ⭐ | ❌ | CLI |
| 12 | [Goose](https://block.github.io/goose/) | Open-source AI агент от Block (Square). Плагинная архитектура, терминальный | Self | ⭐⭐ | ❌ | CLI |

**Практика: что делегировать AI-агенту:**
```
✅ Написать Ansible playbook по описанию
✅ Создать docker-compose.yml для стека
✅ Написать bash-скрипт мониторинга
✅ Разобрать stacktrace и предложить исправление
✅ Создать Nginx config с SSL и rate limiting
✅ Написать Dockerfile по готовому приложению
✅ Сделать code review конфига безопасности
✅ Сгенерировать документацию из кода
```

---

## 33. AI: RAG, агенты и автоматизация

> Платформы для создания AI-приложений: чат-ботов поддержки, RAG по документации, автоматизация процессов с LLM.

| # | Инструмент | Описание | Применение | ⭐ | 🐳 | Альтернативы |
|---|---|---|---|---|---|---|
| 1 | [Dify](https://dify.ai/) | Лидер open-source LLM платформ (50k+ stars). RAG pipeline, агенты, workflow, мониторинг — всё в одном. Docker Compose | Self/Corp | ⭐⭐ | ✅ | Flowise, LangFlow |
| 2 | [Flowise](https://flowiseai.com/) | Визуальный no-code builder LLM-приложений. Drag-and-drop цепочки LangChain. Быстрее для прототипов | Self | ⭐ | ✅ | Dify |
| 3 | [n8n + AI](https://n8n.io/) | Workflow автоматизация с AI-нодами. Подключает Ollama, OpenAI, Anthropic к любому сервису | Self/Corp | ⭐⭐ | ✅ | Zapier AI |
| 4 | [LangChain](https://python.langchain.com/) | Python/JS фреймворк для LLM-приложений. 126k GitHub stars. Основа большинства RAG-проектов | Corp | ⭐⭐⭐ | ✅ | LlamaIndex |
| 5 | [LlamaIndex](https://www.llamaindex.ai/) | Специализируется на RAG и работе со структурированными данными. Проще LangChain для поиска | Corp | ⭐⭐⭐ | ✅ | LangChain |
| 6 | [Langfuse](https://langfuse.com/) | Observability для LLM-приложений. Трейсинг, оценка качества ответов, метрики. Self-hosted | Self/Corp | ⭐⭐ | ✅ | Phoenix (Arize) |
| 7 | [AnythingLLM](https://anythingllm.com/) | Self-hosted корпоративный AI-ассистент. Загружаешь документы — он отвечает на вопросы по ним | Self/Corp | ⭐ | ✅ | Dify |
| 8 | [Perplexica](https://github.com/ItzCrazyKns/Perplexica) | Self-hosted Perplexity AI. Поиск + LLM + веб-источники | Self | ⭐⭐ | ✅ | SearXNG + Ollama |
| 9 | [SearXNG](https://github.com/searxng/searxng) | Privacy-first метапоисковик. Используется как источник данных для RAG-ботов | Self | ⭐ | ✅ | — |
| 10 | [Crew AI](https://www.crewai.com/) | Мультиагентные системы на Python. Несколько LLM-агентов работают совместно над задачей | Corp | ⭐⭐⭐ | ✅ | AutoGen |
| 11 | [AutoGen](https://github.com/microsoft/autogen) | Microsoft фреймворк для мультиагентных систем. Агенты общаются между собой | Corp | ⭐⭐⭐ | ✅ | Crew AI |
| 12 | [Qdrant](https://qdrant.tech/) | Векторная БД для RAG. Хранит embeddings, семантический поиск. Основа AI-поиска по документации | Self/Corp | ⭐⭐ | ✅ | Chroma, Weaviate |
| 13 | [Chroma](https://www.trychroma.com/) | Простая embedding БД для локальных RAG-проектов. Часто в паре с LangChain | Self | ⭐ | ✅ | Qdrant |
| 14 | [Weaviate](https://weaviate.io/) | Векторная БД с гибридным поиском (vector + BM25). GraphQL API | Corp | ⭐⭐ | ✅ | Qdrant |
| 15 | [Milvus](https://milvus.io/) | Масштабируемая векторная БД. Миллиарды векторов, кластеризация, production-grade | Corp | ⭐⭐⭐ | ✅ | Qdrant |

**Пример: AI-бот по внутренней документации за 1 час:**
```
1. Ollama → запустить nomic-embed-text + llama3
2. Qdrant → поднять в Docker
3. Dify → создать Knowledge Base из .md/.pdf файлов
4. Dify → создать чат-бот с RAG
5. Открыть коллегам через Nginx Proxy Manager
```

---

## 34. AI: AIOps — мониторинг и наблюдаемость

> AI, встроенный в инструменты мониторинга. Автоматическое обнаружение аномалий, root cause analysis, снижение alert fatigue.

| # | Инструмент | AI-функция | Применение | ⭐ | Open Source |
|---|---|---|---|---|---|
| 1 | [Grafana](https://grafana.com/) | **ML для аномалий**: Grafana Sift анализирует инциденты, Grafana ML строит baseline и детектирует выбросы | Self/Corp | ⭐⭐ | ✅ |
| 2 | [Prometheus + AI](https://prometheus.io/) | Сам по себе не AI, но **MetricFire, Anomaly Detection** надстройки добавляют ML-анализ метрик | Corp | ⭐⭐⭐ | ✅ |
| 3 | [Elastic / OpenSearch](https://www.elastic.co/) | **ML Jobs**: автоматическое обнаружение аномалий в логах и метриках. OOTB без настройки порогов | Corp | ⭐⭐⭐ | Partial |
| 4 | [SigNoz](https://signoz.io/) | **AI Query Assistant**: спрашиваешь на английском, получаешь PromQL/LogQL запрос | Self/Corp | ⭐⭐ | ✅ |
| 5 | [VictoriaMetrics](https://victoriametrics.com/) | **vmanomaly**: ML-детектор аномалий поверх VM. Отдельный компонент | Corp | ⭐⭐ | Partial |
| 6 | [Netdata](https://www.netdata.cloud/) | **Anomaly Advisor**: встроенный ML, подсвечивает необычные метрики без конфигурации | Self/Corp | ⭐ | ✅ |
| 7 | [Datadog](https://www.datadoghq.com/) | **Watchdog AI**: автоматически анализирует миллиарды метрик, находит root cause. Лучший в классе. SaaS | Corp | ⭐ | ❌ |
| 8 | [Dynatrace](https://www.dynatrace.com/) | **Davis AI**: каузальный AI, находит первопричину, а не корреляции. №1 enterprise AIOps. SaaS | Corp | ⭐⭐ | ❌ |
| 9 | [Splunk](https://www.splunk.com/) | **ML Toolkit + ITSI**: предсказание аномалий, поведенческая аналитика. Enterprise SaaS/On-prem | Corp | ⭐⭐⭐ | ❌ |
| 10 | [OpenObserve](https://openobserve.ai/) | **AI Assistant**: чат по логам и метрикам на русском языке. Self-hosted open-source | Self/Corp | ⭐⭐ | ✅ |
| 11 | [Graylog](https://graylog.org/) | **AI-assisted search**: natural language поиск по логам (v6+) | Corp | ⭐⭐ | Partial |
| 12 | [Coroot](https://coroot.com/) | eBPF + AI. Автоматически строит карту сервисов и детектирует деградации без конфигурации | Self/Corp | ⭐ | ✅ |

**Что AI реально делает в мониторинге:**
```
✅ Baseline anomaly detection — «обычно здесь 100ms, сейчас 2s — аномалия»
✅ Alert correlation — несколько алертов = один инцидент с корневой причиной
✅ Noise reduction — снижение ложных срабатываний на 60-80%
✅ Root cause analysis — автоматически находит виновный сервис/хост
✅ Predictive alerting — предупреждает о проблеме за 30-60 минут
✅ Natural language queries — «покажи все медленные запросы к PostgreSQL за вчера»
```

---

## 35. AI: Безопасность и SIEM

> AI в защите инфраструктуры: обнаружение угроз, анализ поведения, автоматическое реагирование.

| # | Инструмент | AI-функция | Применение | ⭐ | Open Source |
|---|---|---|---|---|---|
| 1 | [Wazuh](https://wazuh.com/) | **ML для UBA**: анализирует поведение пользователей, детектирует аномалии. SIEM + XDR с AI | Self/Corp | ⭐⭐⭐ | ✅ |
| 2 | [CrowdSec](https://www.crowdsec.net/) | **Community AI**: коллективный разум — IP репутация от 100k+ участников. Автоблокировка | Self/Corp | ⭐ | ✅ |
| 3 | [Falco](https://falco.org/) | Runtime security для контейнеров. **AI правила**: детектирует подозрительное поведение в k8s | Corp | ⭐⭐ | ✅ |
| 4 | [Semgrep](https://semgrep.dev/) | **AI-assisted SAST**: находит уязвимости в коде, объясняет их и предлагает исправление | Corp | ⭐⭐ | Partial |
| 5 | [Trivy](https://trivy.dev/) | Сканирует Docker-образы, k8s, IaC на CVE. **AI** в Enterprise версии предлагает исправления | Self/Corp | ⭐ | ✅ |
| 6 | [Snyk](https://snyk.io/) | **DeepCode AI**: анализирует зависимости и код на уязвимости с AI-рекомендациями. SaaS | Corp | ⭐ | ❌ |
| 7 | [SentinelOne](https://www.sentinelone.com/) | **Purple AI**: автономное обнаружение угроз. Один из лучших endpoint AI-SIEM. SaaS | Corp | ⭐⭐ | ❌ |
| 8 | [Microsoft Sentinel](https://azure.microsoft.com/en-us/products/microsoft-sentinel) | **Copilot for Security**: AI-анализ инцидентов, автоматические playbooks. Azure SaaS | Corp | ⭐⭐ | ❌ |
| 9 | [Tenable](https://www.tenable.com/) | **ExposureAI**: приоритизация CVE по реальному риску с помощью AI | Corp | ⭐⭐ | ❌ |
| 10 | [osquery](https://osquery.io/) | SQL-запросы к операционной системе. Основа для AI-анализа состояния хостов | Self/Corp | ⭐⭐ | ✅ |

**Практические AI-сценарии в безопасности:**
```
✅ Anomaly detection в логах auth.log / sshd — «кто-то логинится в 3 ночи из Китая»
✅ CVE prioritization — из 500 уязвимостей AI выделяет 5 критических, реально эксплуатируемых
✅ Автоматический разбор инцидентов — AI читает логи и объясняет что произошло
✅ Генерация YARA/Sigma правил — описываешь угрозу, AI пишет правило
✅ Код-ревью на уязвимости — AI находит SQL injection, XSS, SSRF в PR
✅ Объяснение сложных CVE — «что такое CVE-2024-XXXX и как нас это касается»
```

---

## 36. Как использовать AI в работе администратора

> Конкретные применения, которые реально экономят время прямо сейчас.

### Ежедневные задачи с AI

**1. Разбор незнакомых ошибок**
```bash
# Вставить ошибку в Claude/ChatGPT/локальный LLM:
journalctl -xe | tail -50 | ollama run llama3 "Объясни эти ошибки и что делать"
```

**2. Написание конфигов**
```
Prompt: "Напиши Nginx конфиг для reverse proxy к приложению на localhost:3000,
с SSL через Let's Encrypt, rate limiting 100 req/min, security headers"
```

**3. Написание Ansible playbooks**
```
Prompt: "Напиши Ansible playbook: установить Docker на Ubuntu 24.04,
добавить пользователя deploy в группу docker, настроить UFW"
```

**4. Объяснение команд**
```bash
# Что делает эта команда?
echo "find /var/log -name '*.log' -mtime +30 -exec gzip {} \;" | \
  ollama run llama3 "Объясни эту bash команду построчно"
```

**5. Генерация регулярных выражений**
```
Prompt: "Напиши regex для парсинга Nginx access.log:
IP, метод, путь, код ответа, время ответа в ms"
```

**6. Code review конфигов безопасности**
```
Prompt: "Проверь этот sshd_config на ошибки безопасности и предложи улучшения"
```

**7. Документация инфраструктуры**
```
Prompt: "По этому docker-compose.yml напиши README с описанием стека,
переменными окружения и инструкцией по запуску"
```

**8. Постмортем из логов**
```
Prompt: "Вот логи инцидента. Напиши blameless postmortem:
timeline, root cause, impact, remediation items"
```

---

### Инструменты для RAG по своей документации

Типовая архитектура для команды: **Ollama + Qdrant + Dify**

```
Документация (Confluence/GitLab/файлы)
         ↓ индексирование
      Qdrant (векторная БД)
         ↓ retrieval
      Ollama (llama3/qwen)
         ↓ генерация ответа
    Dify Web UI (для команды)
```

Что загружать в RAG:
- Runbook'и и SOP (стандартные операционные процедуры)
- Постмортемы прошлых инцидентов
- Архитектурные решения (ADR)
- Внутренние вики и README

---

### Self-hosted AI-стек для команды (минимальный)

| Компонент | Инструмент | Ресурсы |
|---|---|---|
| Модели | Ollama | 16GB RAM + GPU опционально |
| Чат-интерфейс | Open WebUI | 512MB RAM |
| RAG-платформа | Dify | 4GB RAM |
| Векторная БД | Qdrant | 1GB RAM |
| Автоматизация | n8n | 512MB RAM |
| **Итого** | | ~22GB RAM на нормальном сервере |

---

### Облачные AI-сервисы для DevOps

| Сервис | Для чего использовать | Стоимость |
|---|---|---|
| [Claude API](https://anthropic.com/) | Анализ кода, документация, complex reasoning | Pay-per-token |
| [OpenAI API](https://openai.com/api/) | GPT-4o для embeddings и чата | Pay-per-token |
| [GitHub Copilot](https://github.com/features/copilot) | IDE autocomplete для всей команды | $19/мес/user |
| [Cloudflare AI Workers](https://developers.cloudflare.com/workers-ai/) | LLM inference в edge, бесплатный tier | Freemium |
| [Groq](https://groq.com/) | Blazing-fast inference Llama/Mixtral. Бесплатный tier | Freemium |
| [Together.ai](https://www.together.ai/) | Дешёвый inference открытых моделей | Pay-per-token |

---

*Всего в каталоге: ~370 инструментов по 36 категориям (включая AI-раздел)*  
*Черновик. Требует редакции и проверки ссылок перед публикацией.*
