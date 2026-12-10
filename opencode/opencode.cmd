@ECHO OFF
IF NOT EXIST "%userprofile%\.config\opencode" MKDIR "%userprofile%\.config\opencode"
IF NOT EXIST "%userprofile%\.local\share\opencode" MKDIR "%userprofile%\.local\share\opencode"

docker ^
	--context default ^
	run ^
		--interactive ^
		--rm ^
		--tty ^
		--env HOME=/home/node ^
		--add-host host.docker.internal:host-gateway ^
		--volume %userprofile%\.config\opencode:/home/node/.config/opencode ^
		--volume %userprofile%\.local\share\opencode:/home/node/.local/share/opencode ^
		--volume %cd%:/workspace ^
		--workdir /workspace ^
	opencode ^
	%*
