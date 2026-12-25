FROM alpine:3.25

RUN apk add -q --no-cache \
        bash \
        make \
        texlive \
        texmf-dist-fontsrecommended \
        texmf-dist-latexextra \
        texmf-dist-plaingeneric

COPY [".", "/usr/src/"]

WORKDIR /usr/src

CMD ["make"]
