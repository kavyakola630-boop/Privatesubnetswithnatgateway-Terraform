resource "aws_vpc" "myvpcdev" {
  cidr_block = var.network_info.vpccidr
  tags = {
    Name = var.network_info.vpcname
  }
}
resource "aws_subnet" "privatesubnets" {
  count = local.pr_subnets_value
  vpc_id = aws_vpc.myvpcdev.id 
  cidr_block = var.network_info.prsub_info[0].subnetcidr[count.index]
  availability_zone = var.network_info.prsub_info[0].subnetazs[count.index] 
  tags = {
    Name = var.network_info.prsub_info[0].subnetnames[count.index]
  } 
  depends_on = [ aws_vpc.myvpcdev ] 
}
  resource "aws_route_table" "myroutenat" {
    vpc_id = aws_vpc.myvpcdev.id 
    count = local.pr_subnets_value 
    route{
        cidr_block = "0.0.0.0/0" 
        nat_gateway_id = aws_nat_gateway.mynat[count.index].id
    } 
    tags = {
        Name = "OWNROUTENAT"
    }
  } 
  resource "aws_nat_gateway" "mynat" {
    count = local.pr_subnets_value 
    connectivity_type = "private" 
    subnet_id = aws_subnet.privatesubnets[0].id
  } 
  resource "aws_route_table_association" "myprsub" {
    count = local.pr_subnets_value 
    route_table_id = aws_route_table.myroutenat[count.index].id 
    subnet_id = aws_subnet.privatesubnets[0].id
  }