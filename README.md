# Audio Converter

A Java web app for converting audio files between MP3, WAV, OGG, AAC, FLAC, M4A, WMA, and OPUS.

## Requirements

- JDK 11 or later
- Maven
- Apache Tomcat 9
- FFmpeg and ffprobe on `PATH`

Tomcat is expected at `C:\tools\tomcat9`. Set `JAVA_HOME` to your installed JDK before starting Tomcat.

## Run locally on Windows

Open Command Prompt in the project folder and run:

```bat
cd /d C:\audio-converter
mvn clean package
set "JAVA_HOME=C:\Program Files\Java\jdk-25.0.2"
set "CATALINA_HOME=C:\tools\tomcat9"
copy /Y "target\audio-converter.war" "%CATALINA_HOME%\webapps\audio-converter.war"
call "%CATALINA_HOME%\bin\startup.bat"
```

If your JDK is installed in a different folder, change the `JAVA_HOME` path to that JDK's directory.

Open [http://localhost:8080/audio-converter/](http://localhost:8080/audio-converter/).

To stop Tomcat:

```bat
call "%CATALINA_HOME%\bin\shutdown.bat"
```

## Publish the Docker image

The GitHub Actions workflow builds and publishes `bmmtechs/audioconverter` when code is pushed to a branch or a `v*` tag. It publishes the branch or release tag and a `sha-<commit>` tag; `latest` is updated for the default branch and version tags.

Add a Docker Hub access token as the repository Actions secret `DOCKERHUB_TOKEN` under **Settings → Secrets and variables → Actions**. The workflow logs in as `bmmtechs` and uses the existing `Dockerfile`.
