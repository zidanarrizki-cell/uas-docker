FROM nginx:alpine

# Daftarkan ARG versi asli Bahasa Inggris
ARG SITE_NAME
ARG TAGLINE
ARG LAUNCH_DATE
ARG OWNER_NAME
ARG CONTACT_EMAIL
ARG RUNTIME_ENV

# Set environment runtime container
ENV RUNTIME_ENV=${RUNTIME_ENV}

# Copy seluruh aset HTML dan CSS
COPY ./html /usr/share/nginx/html

# Jalankan skrip pengganti placeholder asli bawaan soal
RUN apk add --no-cache tzdata coreutils && \
    cp /usr/share/zoneinfo/Asia/Jakarta /etc/localtime && \
    echo "Asia/Jakarta" > /etc/timezone && \
    BUILD_TIME=$(date +"%d %b %Y %H:%M WIB") && \
    sed -i "s|SITE_NAME_PLACEHOLDER|${SITE_NAME}|g" /usr/share/nginx/html/index.html && \
    sed -i "s|TAGLINE_PLACEHOLDER|${TAGLINE}|g" /usr/share/nginx/html/index.html && \
    sed -i "s|LAUNCH_DATE_PLACEHOLDER|${LAUNCH_DATE}|g" /usr/share/nginx/html/index.html && \
    sed -i "s|OWNER_NAME_PLACEHOLDER|${OWNER_NAME}|g" /usr/share/nginx/html/index.html && \
    sed -i "s|CONTACT_EMAIL_PLACEHOLDER|${CONTACT_EMAIL}|g" /usr/share/nginx/html/index.html && \
    sed -i "s|RUNTIME_ENV_PLACEHOLDER|${RUNTIME_ENV}|g" /usr/share/nginx/html/index.html && \
    sed -i "s|BUILD_TIME_PLACEHOLDER|${BUILD_TIME}|g" /usr/share/nginx/html/index.html && \
    apk del tzdata coreutils
