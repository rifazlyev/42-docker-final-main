FROM golang:1.22 as builder
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download  && go mod verify
COPY . ./
RUN CGO_ENABLED=0 go build -o parcel ./

FROM alpine:3.19 as parcel
WORKDIR /app
COPY --from=builder /app/tracker.db ./
COPY --from=builder /app/parcel ./
ENTRYPOINT ["./parcel"]
