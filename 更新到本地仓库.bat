@echo off
chcp 65001


cd /d %~dp0

echo base-java
powershell -c "(Get-Content 'base-java\Dockerfile') -replace 'FROM \${JITSI_REPO}/base:\${BASE_TAG}', 'FROM lianshufeng/meet-jitsi:base' | Set-Content 'base-java\Dockerfile'"


echo prosody
powershell -c "(Get-Content 'prosody\Dockerfile') -replace 'FROM \${JITSI_REPO}/base:\${BASE_TAG}', 'FROM lianshufeng/meet-jitsi:base' | Set-Content 'prosody\Dockerfile'"


echo web
powershell -c "(Get-Content 'web\Dockerfile') -replace 'FROM \${JITSI_REPO}/base:\${BASE_TAG}', 'FROM lianshufeng/meet-jitsi:base' | Set-Content 'web\Dockerfile'"

echo jicofo
powershell -c "(Get-Content 'jicofo\Dockerfile') -replace 'FROM \${JITSI_REPO}/base-java:\${BASE_TAG}', 'FROM lianshufeng/meet-jitsi:base-java' | Set-Content 'jicofo\Dockerfile'"

echo jvb
powershell -c "(Get-Content 'jvb\Dockerfile') -replace 'FROM \${JITSI_REPO}/base-java:\${BASE_TAG}', 'FROM lianshufeng/meet-jitsi:base-java' | Set-Content 'jvb\Dockerfile'"

echo jibri 远程屏幕录制
powershell -c "(Get-Content 'jibri\Dockerfile') -replace 'FROM \${JITSI_REPO}/base-java:\${BASE_TAG}', 'FROM lianshufeng/meet-jitsi:base-java' | Set-Content 'jibri\Dockerfile'"

echo jigasi 实时转写
powershell -c "(Get-Content 'jigasi\Dockerfile') -replace 'FROM \${JITSI_REPO}/base-java:\${BASE_TAG}', 'FROM lianshufeng/meet-jitsi:base-java' | Set-Content 'jigasi\Dockerfile'"



echo docker-compose.yml

powershell -c "(Get-Content 'docker-compose.yml') -replace 'image: (?:jitsi|\$\{JITSI_IMAGE_REPO:-ghcr\.io/jitsi\})/web:\${JITSI_IMAGE_VERSION:-unstable}', 'image: lianshufeng/meet-jitsi:web' | Set-Content 'docker-compose.yml'"

powershell -c "(Get-Content 'docker-compose.yml') -replace 'image: (?:jitsi|\$\{JITSI_IMAGE_REPO:-ghcr\.io/jitsi\})/prosody:\${JITSI_IMAGE_VERSION:-unstable}', 'image: lianshufeng/meet-jitsi:prosody' | Set-Content 'docker-compose.yml'"

powershell -c "(Get-Content 'docker-compose.yml') -replace 'image: (?:jitsi|\$\{JITSI_IMAGE_REPO:-ghcr\.io/jitsi\})/jicofo:\${JITSI_IMAGE_VERSION:-unstable}', 'image: lianshufeng/meet-jitsi:jicofo' | Set-Content 'docker-compose.yml'"

powershell -c "(Get-Content 'docker-compose.yml') -replace 'image: (?:jitsi|\$\{JITSI_IMAGE_REPO:-ghcr\.io/jitsi\})/jvb:\${JITSI_IMAGE_VERSION:-unstable}', 'image: lianshufeng/meet-jitsi:jvb' | Set-Content 'docker-compose.yml'"


:: jibri.yml 远程屏幕录制
powershell -c "(Get-Content 'jibri.yml') -replace 'image: (?:jitsi|\$\{JITSI_IMAGE_REPO:-ghcr\.io/jitsi\})/jibri:\${JITSI_IMAGE_VERSION:-unstable}', 'image: lianshufeng/meet-jitsi:jibri' | Set-Content 'jibri.yml'"

:: jigasi.yml 实时转写
powershell -c "(Get-Content 'jigasi.yml') -replace 'image: (?:jitsi|\$\{JITSI_IMAGE_REPO:-ghcr\.io/jitsi\})/jigasi:\${JITSI_IMAGE_VERSION:-unstable}', 'image: lianshufeng/meet-jitsi:jigasi' | Set-Content 'jigasi.yml'"



:: 删掉工作流,暂时不用删掉工作流
:: rd /s /q .github

pause 