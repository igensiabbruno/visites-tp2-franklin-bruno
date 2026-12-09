variable "TAG" {
  default = "dev"
}

group "default" {
  targets = ["app"]
}

target "app" {
  context    = "."
  dockerfile = "Dockerfile"
  tags       = ["ghcr.io/igensiabbruno/visites-tp2-franklin-bruno:${TAG}"]
  platforms  = ["linux/amd64"]
}
