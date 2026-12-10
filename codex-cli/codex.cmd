@ECHO OFF
IF NOT EXIST "%userprofile%\.codex" MKDIR "%userprofile%\.codex"


IF EXIST "%userprofile%\.gitconfig\" (
	ECHO error: %userprofile%\.gitconfig exists but is not a file 1>&2
	EXIT /B 1
)
IF NOT EXIST "%userprofile%\.gitconfig" TYPE NUL > "%userprofile%\.gitconfig"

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
		--volume %userprofile%\.gitconfig:/home/node/.gitconfig:ro ^
		--volume %cd%:/workspace ^
		--workdir /workspace ^
	codex-cli ^
	%*
