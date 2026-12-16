#!/bin/bash
set -e

echo "== Starting Minikube =="
minikube status >/dev/null 2>&1 || minikube start --memory 3072 --cpus 2
kubectl config use-context minikube

echo "== Building app image =="
./mvnw clean package -DskipTests
minikube image build -t webapp:1 .

echo "== Applying manifests =="
kubectl apply -f mysql-configmap.yaml
kubectl apply -f pv.yaml -f pvc.yaml
kubectl apply -f mysql-deployment.yaml
kubectl apply -f service.yaml
kubectl rollout status deployment/mysql --timeout=180s
kubectl apply -f webapp-deployment.yaml
kubectl rollout status deployment/webapp --timeout=180s
kubectl apply -f jenkins-deployment.yaml
kubectl rollout status deployment/jenkins --timeout=300s
kubectl apply -f nexus-deployment.yaml
kubectl rollout status deployment/nexus --timeout=900s

echo "== Verification =="
kubectl get configmap
kubectl get deployments
kubectl get svc
kubectl get pv,pvc
kubectl get pods
