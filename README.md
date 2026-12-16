# DevOps Final Project

Prerequisites: Docker, minikube, kubectl, JDK 17, git.
GitHub: https://github.com/Serranok3/devops-final

## Run everything
    chmod +x deploy.sh
    ./deploy.sh

## Apply and verify each file
| File | Apply | Verify |
|---|---|---|
| mysql-configmap.yaml | kubectl apply -f mysql-configmap.yaml | kubectl get configmap mysql-config |
| pv.yaml | kubectl apply -f pv.yaml | kubectl get pv |
| pvc.yaml | kubectl apply -f pvc.yaml | kubectl get pvc |
| mysql-deployment.yaml | kubectl apply -f mysql-deployment.yaml | kubectl get pods; kubectl logs deployment/mysql |
| jenkins-deployment.yaml | kubectl apply -f jenkins-deployment.yaml | kubectl get pods; kubectl logs deployment/jenkins |
| nexus-deployment.yaml | kubectl apply -f nexus-deployment.yaml | kubectl get pods; kubectl logs deployment/nexus |
| service.yaml | kubectl apply -f service.yaml | kubectl get svc |
| webapp-deployment.yaml | kubectl apply -f webapp-deployment.yaml | kubectl get pods; curl localhost:8080/db |

## Image
webapp:1 (built with: minikube image build -t webapp:1 .)

## Access (each in its own terminal)
    kubectl port-forward service/jenkins 8083:8080   -> http://127.0.0.1:8083
    kubectl port-forward service/nexus 8081:8081     -> http://127.0.0.1:8081
    kubectl port-forward deployment/webapp 8080:8080 -> http://127.0.0.1:8080 and /db

## Jenkins and Nexus
Credential ID: nexus-credentials. The pipeline reads the Jenkinsfile from this repo (branch main) and uploads the JAR to the Nexus repository maven-hosted.
Initial passwords:
    kubectl exec deployment/jenkins -- cat /var/jenkins_home/secrets/initialAdminPassword
    kubectl exec deployment/nexus -- cat /nexus-data/admin.password
