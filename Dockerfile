FROM centos:7
LABEL maintainer="bimsol4real+1@gmail.com"

# Update CentOS repository to use the Vault
RUN sed -i 's|^mirrorlist=|#mirrorlist=|g' /etc/yum.repos.d/CentOS-*.repo && \
    sed -i 's|^#baseurl=http://mirror.centos.org|baseurl=http://vault.centos.org|g' /etc/yum.repos.d/CentOS-*.repo

# Install necessary packages
RUN yum install -y httpd zip unzip curl

# Download and extract the website template
WORKDIR /var/www/html/
RUN curl -L -o html5-boilerplate.zip https://github.com/h5bp/html5-boilerplate/archive/refs/heads/main.zip && \
    unzip html5-boilerplate.zip && \
    cp -rvf html5-boilerplate-main/* . && \
    rm -rf html5-boilerplate.zip html5-boilerplate-main

# Expose port 80 and set the default command
EXPOSE 80
CMD ["/usr/sbin/httpd", "-D", "FOREGROUND"]