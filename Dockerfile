FROM jenkins/jenkins:2.440.1

ENV JAVA_OPTS="-Djenkins.install.runSetupWizard=false"

ENV CASC_JENKINS_CONFIG=/var/jenkins_home/casc_configs

USER root

RUN mkdir /var/jenkins_home/casc_configs && \
    apt-get update && \
    apt-get install -y make git g++ libcriterion-dev && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

COPY my_marvin_plugins.txt /usr/share/jenkins/ref/plugins.txt
COPY my_marvin.yml /var/jenkins_home/casc_configs/my_marvin.yml
COPY job_dsl.groovy /var/jenkins_home/job_dsl.groovy

RUN jenkins-plugin-cli --plugin-file /usr/share/jenkins/ref/plugins.txt

USER jenkins
