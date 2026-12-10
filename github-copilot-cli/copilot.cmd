@ECHO OFF
IF NOT EXIST "%userprofile%\.copilot" MKDIR "%userprofile%\.copilot"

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
		--volume %cd%:/workspace ^
		--workdir /workspace ^
	github-copilot-cli ^
	%*
