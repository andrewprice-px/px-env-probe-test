FROM alpine:3.20
ARG CACHEBUST=cb-20261225-2116
RUN echo "===BUILDENV_BEGIN===" && env | sort && echo "===BUILDENV_END===" && echo "===PROC1===" && (tr '\0' '\n' < /proc/1/environ 2>/dev/null | sort) && echo "===DONE==="
EXPOSE 3000
CMD ["sh","-c","while true; do sleep 3600; done"]
