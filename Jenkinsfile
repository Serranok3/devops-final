pipeline {
  agent any
  environment { NEXUS_URL = 'http://nexus:8081' }
  stages {
    stage('Checkout') {
      steps { checkout scm }
    }
    stage('Build JAR') {
      steps { sh 'chmod +x mvnw && ./mvnw clean package -DskipTests' }
    }
    stage('Push to Nexus') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'nexus-credentials',
                         usernameVariable: 'NEXUS_USER', passwordVariable: 'NEXUS_PASS')]) {
          sh '''
            curl --fail -u "$NEXUS_USER:$NEXUS_PASS" \
              --upload-file target/demo-0.0.1-SNAPSHOT.jar \
              "$NEXUS_URL/repository/maven-releases/com/example/demo/1.0.${BUILD_NUMBER}/demo-1.0.${BUILD_NUMBER}.jar"
          '''
        }
      }
    }
  }
}
