pipeline {
  agent { label 'nodejs' }

  options {
    timeout(time: 20, unit: 'MINUTES')
    disableConcurrentBuilds()
  }

  environment {
    NVM_DIR = "${env.HOME}/.nvm"
  }

  stages {
    stage('Checkout') {
      steps {
        checkout([
          $class: 'GitSCM',
          branches: [[name: env.BRANCH_NAME ?: env.TAG_NAME]],
          // Stated rather than left to the plugin's default. The tags come with it, and
          // the checks against a release depend on them.
          userRemoteConfigs: [[
            url: 'https://github.com/Martwall/kusinta-iot-schema.git',
            credentialsId: 'iot-schema-github-pat',
            refspec: '+refs/heads/*:refs/remotes/origin/*'
          ]]
        ])
      }
    }

    stage('Setup') {
      steps {
        sh '''
          . "$NVM_DIR/nvm.sh"
          nvm use 24
          cd gen/js && npm ci
        '''
      }
    }

    // The manifests agree, and a package that differs from the release its version names
    // has a new one: without it nothing is published, and the build would be green.
    stage('Version check') {
      steps {
        // The workspace is reused: what an earlier build generated and never committed
        // would count as part of this package.
        sh 'git clean -fdq -- proto gen'
        sh './release-checks.sh version'
      }
    }

    stage('Lint') {
      steps {
        sh '''
          . "$NVM_DIR/nvm.sh"
          nvm use 24
          ./buf.sh lint
        '''
      }
    }

    stage('Generate') {
      steps {
        sh '''
          . "$NVM_DIR/nvm.sh"
          nvm use 24
          ./release-checks.sh clear
          ./buf.sh generate
          # Dart is generated separately: it needs --include-imports --include-wkt
          # to emit well-known types locally (protobuf ^4.x doesn't bundle them).
          ./buf.sh generate --template buf.gen.dart.yaml --include-imports --include-wkt
        '''
        // The Dart leg barrels are derived from what buf just emitted, so a new
        // proto reaches them without anyone remembering to edit a list.
        sh 'python3 gen-dart-barrels.py'
      }
    }

    // Dart is read from the git tag, so it gets the committed code and not what was just
    // generated: the two must be the same.
    stage('Generated code is committed') {
      steps {
        sh '''
          STALE=$(git status --porcelain -- gen)
          [ -z "$STALE" ] || { echo "$STALE"; echo "gen/ is stale: generate and commit it"; exit 1; }
        '''
      }
    }

    stage('Test JavaScript') {
      steps {
        sh '''
          . "$NVM_DIR/nvm.sh"
          nvm use 24
          cd gen/js && npm test
        '''
      }
    }

    stage('Test Python') {
      steps {
        sh '''
          cd gen/python
          python3 -m venv .venv
          . .venv/bin/activate
          pip install --quiet -e ".[dev]"
          python3 -m pytest tests/ -v
        '''
      }
    }

    // The Dart package is consumed by git tag rather than a registry, so nothing
    // downstream compiles it before a release goes out. `dart analyze` is what
    // catches a generated tree that does not build — an ambiguous export across
    // the leg barrels, most of all, which is invisible to buf and to the JS and
    // Python suites.
    //
    // --no-fatal-warnings: warnings are fatal by default, and almost every
    // warning this tree can produce is about generated code that cannot be
    // edited here — a deprecated member after a protobuf runtime bump, say. The
    // only fix would be a different plugin version, so failing the release on
    // one blocks a schema change for a reason unrelated to the schema. Warnings
    // still print; errors, which mean the tree does not compile, still fail.
    // Infos are not fatal by default, so there is nothing to pass for them.
    stage('Analyze Dart') {
      steps {
        sh '''
          cd gen/dart
          dart pub get
          dart analyze --no-fatal-warnings
        '''
      }
    }

    // On every branch and on main, before the tag is set: a tag cannot be taken back. No
    // credentials here: this runs after the branch's own code, so the PAT stays in
    // Checkout, which fetches the tags, and in the main-only stages.
    stage('Compare with last release') {
      when { not { buildingTag() } }
      steps {
        sh '''
          . "$NVM_DIR/nvm.sh"
          nvm use 24
          ./release-checks.sh compare
        '''
      }
    }

    stage('Tag Release') {
      when { branch 'main' }
      steps {
        withCredentials([usernamePassword(credentialsId: 'iot-schema-github-pat', usernameVariable: 'GIT_USER', passwordVariable: 'GIT_TOKEN')]) {
          sh '''
            git config --local credential.helper '!f() { echo "username=$GIT_USER"; echo "password=$GIT_TOKEN"; }; f'
            VERSION=$(python3 -c "import json; print(json.load(open('gen/js/package.json'))['version'])")
            TAG="v${VERSION}"
            if git rev-parse "$TAG" >/dev/null 2>&1; then
              echo "Tag $TAG already exists — skipping."
            else
              git tag "$TAG"
              # A tag that stayed here alone would read as a release to the next build.
              git push origin "$TAG" || { git tag -d "$TAG"; git config --local --unset-all credential.helper; exit 1; }
              echo "Tagged $TAG"
            fi
            git config --local --unset-all credential.helper || true
          '''
        }
      }
    }

    stage('Publish npm') {
      when { branch 'main' }
      steps {
        withCredentials([string(credentialsId: 'npm-kusinta-iot-schema-token', variable: 'NPM_KUSINTA_IOT_SCHEMA_TOKEN')]) {
          sh '''
            . "$NVM_DIR/nvm.sh"
            nvm use 24
            VERSION=$(python3 -c "import json; print(json.load(open('gen/js/package.json'))['version'])")
            if npm view "@kusinta/iot-schema@${VERSION}" version >/dev/null 2>&1; then
              echo "@kusinta/iot-schema@${VERSION} already published — skipping."
            else
              echo '//registry.npmjs.org/:_authToken=${NPM_KUSINTA_IOT_SCHEMA_TOKEN}' > gen/js/.npmrc
              cd gen/js && npm publish --access public --tag latest
              echo "Published @kusinta/iot-schema@${VERSION}"
            fi
          '''
        }
      }
    }

    stage('Publish PyPI') {
      when { branch 'main' }
      steps {
        withCredentials([string(credentialsId: 'pypi-kusinta-iot-schema-token', variable: 'PYPI_TOKEN')]) {
          sh '''
            cd gen/python
            python3 -m venv .venv-publish
            . .venv-publish/bin/activate
            pip install --quiet build twine
            rm -rf dist
            python3 -m build
            TWINE_USERNAME=__token__ TWINE_PASSWORD="$PYPI_TOKEN" \
              twine upload --skip-existing dist/*
          '''
        }
      }
    }
  }

  post {
    always {
      sh 'rm -f gen/js/.npmrc'
      sh 'rm -rf gen/python/dist gen/python/.venv-publish'
    }
    failure {
      echo 'Pipeline failed — check buf generate output and test results above.'
    }
  }
}
