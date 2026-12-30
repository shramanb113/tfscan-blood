locals {
  acls = { a = [{ x = "1" }, { x = "2" }] }
  flat = ["p", "q"]
}

module "literal" {
  source  = "./m"
  on      = true
  subnets = ["a"]
  rules   = [{ x = "1" }, { x = "2" }]
}


module "picked" {
  source  = "./m"
  on      = true
  subnets = ["a"]
  rules   = local.acls["a"]
}

module "joined" {
  source  = "./m"
  on      = true
  subnets = ["a"]
  rules   = concat([{ x = "1" }], [{ x = "2" }])
}
