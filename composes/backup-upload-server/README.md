# Backup uploader server
[Backup upload server](https://github.com/lasercata/backup_upload_server) is simple server to upload files (in this case, backups)

## Setup
Note that there is a `docker-compose.yaml` file in the folder `backup_upload_server/`, but this one is an example, and not configured to run on this stack.

Create the `.env` from the example:
```
cp backup_upload_server/.env.example .env
```

Update the important values:
- `token`: change the token

Create and chown the folder that will contain backups:
```
mkdir -p /srv/docker/backups/remote/
chown 10001:10001 /srv/docker/backups/remote/
```

In the domain manager, add a line:

| Sub-domain | TTL  | Type | Value        |
| ---------- | ---- | ---- | ------------ |
| backup     | 3600 | A    | [Server IP]  |


In the nginx proxy manager, add a *proxy host*:
```
Domain name: backup.domain.tld
Scheme: http
Forward Hostname / IP: backup-upload-server
Forward Port: 8080
SSL Certificate (SSL tab): request a new certificate
```

/!\ Important /!\
Raise the file size nginx allows to receive: in the proxy host custom settings (top right wheel), add:
```nginx
client_max_body_size 5g;
```

Then launch the docker:
```
docker compose up -d
```
