@ECHO OFF
IF NOT EXIST "%userprofile%\.codex" MKDIR "%userprofile%\.codex"

docker ^
	--context default ^
	run ^
		--interactive ^
		--rm ^
		--tty ^
		--env HOME=/home/node ^
		--env OPENAI_API_KEY ^
		--add-host host.docker.internal:host-gateway ^
		--volume %userprofile%\.codex:/home/node/.codex ^
		--volume %cd%:/workspace ^
		--workdir /workspace ^
	codex-cli ^
	%*
