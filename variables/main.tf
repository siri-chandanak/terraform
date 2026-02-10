provider aws {
    region = "us-east-1"
}

# Strings
variable my_string {
    type = string
    default = "my_string"
}

# Numbers
variable my_num {
    type = number
    default = 12
}

# Boolean
variable my_bool {
    default = false
}

#list of booleans
variable my_list_bool {
    type = list(bool)
    default = [true,false,true]
}
#list of strings
variable my_list_strings {
    type = list(string)
    default = ["str1","str2","str3"]
}
#list of numbers
variable my_list {
    type = list(number)
    default = [12,21,121]
}

#Maps
variable my_map {
    type = map
    default = {
        key1 = "value1"
        key2 = "value2"
        key3 = "value3"
    }
}

# Input variable
variable my_input {
  type        = string
  description = "Set the name of VPC"
}


resource "aws_vpc" "my_vpc" {
    cidr_block = "192.168.0.0/24"
    tags = {
        Name = var.my_tuple[0]
        # "${var.my_string}" --> for string interpolation, to use inside strings
        # Name = var.my_list[0]  --> for lists
        # Name = var.my_map["key1"]  --> for keys
        # Name = var.my_string


    }
}

# Output variable
output "my_output" {
    value = aws_vpc.my_vpc.id
}

# Tuples
variable my_tuple {
    type = tuple([string,number,bool,string])
    default = ["str1",12,true,"str2"]
}

# Objects
variable my_object {
    type = object({name = string, port = list(number)})
    default = {
        name = "siri"
        port = [12,21,222]
    }
}