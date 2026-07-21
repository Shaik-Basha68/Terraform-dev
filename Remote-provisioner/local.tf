locals {
  Project_Name = "Crompton"
  azs=slice(data.aws_availability_zones.available.names, 0, 2)
}
