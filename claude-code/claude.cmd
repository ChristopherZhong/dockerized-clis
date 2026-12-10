@ECHO OFF
IF NOT EXIST "%userprofile%\.claude" MKDIR "%userprofile%\.claude"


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
		--env HOME=/home/agent ^
		--env ANTHROPIC_API_KEY ^
		--env CLAUDE_CODE_OAUTH_TOKEN ^
		--add-host host.docker.internal:host-gateway ^
		--volume %userprofile%\.claude:/home/agent/.claude ^
		--volume %userprofile%\.gitconfig:/home/agent/.gitconfig:ro ^
		--volume %cd%:/workspace ^
		--workdir /workspace ^
	claude-code ^
	%*
