-- Local Notes.app: double-click opens Local Notes in a browser app window.

on run
	set helper to (POSIX path of (path to me)) & "Contents/Resources/open-notes.sh"
	do shell script "/bin/bash " & quoted form of helper & " > /dev/null 2>&1 &"
end run
