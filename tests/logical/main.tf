module "defaults" { source = "./m" }

module "disabled" {
  source = "./m"
  create = false
}
