- name: Setup Tomcat8 & Deploy Artifact
  hosts: appservgrp
  # gather_facts: no
  vars: 
    timestamp: "{{ansible_date_time.date}}_{{ansible_date_time.hour}}_{{ansible_date_time.mibute}}"
    tom_url: https://archive.apache.org/dist/tomcat/tomcat-8/v8.5.37/bin/apache-tomcat-8.5.37.tar.gz
  tasks: 
    - name: install JDK on Centos 6/7
      yum: 
        name: java-1.8.0-openjdk.x86_64
        state: present
      when: ansible_distribution == 'CentOS'
