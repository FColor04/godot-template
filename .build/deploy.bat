call config.bat
butler push html5 %owner%/%project_name%:html5
butler push windows-x86_64 %owner%/%project_name%:windows-x86_64
butler push windows-x86_32 %owner%/%project_name%:windows-x86_32
butler push linux-x86_64 %owner%/%project_name%:linux-x86_64
butler push linux-x86_32 %owner%/%project_name%:linux-x86_32
butler push macOs/%project_name%.zip %owner%/%project_name%:macOs-x86_64