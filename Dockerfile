FROM golang:latest AS base
RUN apt-get update && apt-get install git
RUN go install go.k6.io/xk6/cmd/xk6@latest
RUN xk6 build --with github.com/LeonAdato/xk6-output-statsd

FROM alpine:latest AS final
COPY --from=base /go/k6 /usr/bin/k6
WORKDIR /home/go
ENTRYPOINT ["k6"]
