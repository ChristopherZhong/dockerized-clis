@ECHO OFF
IF NOT EXIST "%userprofile%\.claude" MKDIR "%userprofile%\.claude"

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
		--volume %cd%:/workspace ^
		--workdir /workspace ^
	claude-code ^
	%*
