# boutique-build-test

Minimal services for testing the Jenkins build steps. Push each folder (or the whole repo) and point the pipeline at it.

| Test | Folder | Jenkins step | Command | Expected |
|------|--------|--------------|---------|----------|
| BLD-05 | adservice | Gradle Build (JDK 17+) | `./gradlew build` | BUILD SUCCESSFUL, `build/libs/adservice-1.0.0.jar`, console prints `BUILD-JDK: <version>` |
| BLD-06 | nodeservice | npm Build | `npm ci && npm run build` | `dist/server.js` + `dist/BUILD_INFO.txt` created |
| BLD-07 | cartservice | Docker Build and Push (compile inside Dockerfile) | `docker build -t <registry>/cartservice:test cartservice` | Image built and pushed; Jenkins needs no dotnet |

Negative checks:
- BLD-05: select JDK 11 -> build fails (source/target 17). Confirms the JDK selection is honored.
- BLD-06: delete `nodeservice/src` -> `npm run build` fails.
- BLD-07: break `cartservice/src/Program.cs` -> docker build fails at `dotnet publish`.

Run images: adservice port 9555 (java -jar), nodeservice 7000, cartservice 7070 (`/healthz`).
