# # Creating a New Key
resource "aws_key_pair" "Key_Pair" {
  # Name of the Key
  key_name = "shehroz-key"
  # Adding the SSH authorized key !
  public_key = file("~/.ssh/my_key.pub")
}
