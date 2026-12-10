@ECHO OFF
IF NOT EXIST "%userprofile%\.copilot" MKDIR "%userprofile%\.copilot"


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
		--env COPILOT_GITHUB_TOKEN ^
		--env GH_TOKEN ^
		--env GITHUB_TOKEN ^
		--add-host host.docker.internal:host-gateway ^
		--volume %userprofile%\.copilot:/home/node/.copilot ^
		--volume %userprofile%\.gitconfig:/home/node/.gitconfig:ro ^
		--volume %cd%:/workspace ^
		--workdir /workspace ^
	github-copilot-cli ^
	%*
