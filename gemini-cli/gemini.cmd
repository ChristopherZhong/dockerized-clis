@ECHO OFF
IF NOT EXIST "%userprofile%\.gemini" MKDIR "%userprofile%\.gemini"

docker ^
	--context default ^
	run ^
		--interactive ^
		--rm ^
		--tty ^
		--env HOME=/home/node ^
		--env GEMINI_API_KEY ^
		--env GOOGLE_API_KEY ^
		--add-host host.docker.internal:host-gateway ^
		--volume %userprofile%\.gemini:/home/node/.gemini ^
		--volume %cd%:/workspace ^
		--workdir /workspace ^
	gemini-cli ^
	%*
