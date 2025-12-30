output "vpc_id" {
  value = aws_vpc.myvpcdev.id 
} 
output "prsubids" {
  value = aws_subnet.privatesubnets[*].id
} 
output "routeid" {
  value = aws_route_table.myroutenat[0].id
} 
output "natgid" {
  value = aws_nat_gateway.mynat[0].id
}