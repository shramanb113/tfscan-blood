resource "aws_s3_bucket" "b1" {
  bucket = "n1"
}

resource "aws_s3_bucket_acl" "c1" {
  bucket = aws_s3_bucket.b1.id
  acl = "private"
}

resource "aws_s3_bucket" "b2" {
  bucket = "n2"
}

resource "aws_s3_bucket_acl" "c2" {
  bucket = aws_s3_bucket.b2.id
}

resource "aws_s3_bucket" "b3" {
  bucket = "n3"
}

resource "aws_s3_bucket_acl" "c3" {
  bucket = aws_s3_bucket.b3.id
  acl = "public-read"
}

resource "aws_s3_bucket" "b4" {
  bucket = "n4"
}

resource "aws_s3_bucket_acl" "c4" {
  bucket = aws_s3_bucket.b4.id
  acl = "public-read-write"
}

resource "aws_s3_bucket" "b5" {
  bucket = "n5"
}

resource "aws_s3_bucket_acl" "c5" {
  bucket = aws_s3_bucket.b5.id
  access_control_policy {
    grant {
      permission = "READ"
      grantee {
        uri = "http://acs.amazonaws.com/groups/global/AllUsers"
        type = "Group"
      }
    }
  }
}

resource "aws_s3_bucket" "b6" {
  bucket = "n6"
}

resource "aws_s3_bucket_acl" "c6" {
  bucket = aws_s3_bucket.b6.id
  acl = "public-read"
}

resource "aws_s3_bucket_policy" "x6_0" {
  bucket = aws_s3_bucket.b6.id
  policy = jsonencode({"Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:*", "Resource": "*", "Condition": {"Bool": {"aws:SecureTransport": "false"}}}]})
}

resource "aws_s3_bucket" "b7" {
  bucket = "n7"
}

resource "aws_s3_bucket_acl" "c7" {
  bucket = aws_s3_bucket.b7.id
  acl = "public-read"
}

resource "aws_s3_bucket_policy" "x7_0" {
  bucket = aws_s3_bucket.b7.id
  policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:*", "Resource": "*", "Condition": {"Bool": {"aws:SecureTransport": "true"}}}]})
}

resource "aws_s3_bucket" "b8" {
  bucket = "n8"
}

resource "aws_s3_bucket_acl" "c8" {
  bucket = aws_s3_bucket.b8.id
  acl = "public-read"
}

resource "aws_s3_bucket_policy" "x8_0" {
  bucket = aws_s3_bucket.b8.id
  policy = jsonencode({"Statement": [{"Effect": "Allow", "Principal": "*", "Action": "s3:*", "Resource": "*", "Condition": {"Bool": {"aws:SecureTransport": "false"}}}]})
}

resource "aws_s3_bucket" "b9" {
  bucket = "n9"
}

resource "aws_s3_bucket_acl" "c9" {
  bucket = aws_s3_bucket.b9.id
  acl = "public-read"
}

resource "aws_s3_bucket_policy" "x9_0" {
  bucket = aws_s3_bucket.b9.id
  policy = jsonencode({"Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:*", "Resource": "*", "Condition": {"Bool": {"aws:SecureTransport": "true"}}}]})
}

resource "aws_s3_bucket" "b10" {
  bucket = "n10"
}

resource "aws_s3_bucket_acl" "c10" {
  bucket = aws_s3_bucket.b10.id
  acl = "public-read"
}

resource "aws_s3_bucket_policy" "x10_0" {
  bucket = aws_s3_bucket.b10.id
  policy = jsonencode({"Statement": []})
}

resource "aws_s3_bucket" "b11" {
  bucket = "n11"
}

resource "aws_s3_bucket_acl" "c11" {
  bucket = aws_s3_bucket.b11.id
  acl = "public-read"
}

resource "aws_s3_bucket_website_configuration" "x11_0" {
  bucket = aws_s3_bucket.b11.id
}

resource "aws_s3_bucket" "b12" {
  bucket = "n12"
}

resource "aws_s3_bucket_acl" "c12" {
  bucket = aws_s3_bucket.b12.id
  acl = "public-read"
}

resource "aws_s3_bucket_public_access_block" "x12_0" {
  bucket = aws_s3_bucket.b12.id
  block_public_acls = true
}

resource "aws_s3_bucket" "b13" {
  bucket = "n13"
}

resource "aws_s3_bucket_acl" "c13" {
  bucket = aws_s3_bucket.b13.id
  acl = "public-read"
}

resource "aws_s3_bucket_public_access_block" "x13_0" {
  bucket = aws_s3_bucket.b13.id
  restrict_public_buckets = false
  block_public_acls = false
}

resource "aws_s3_bucket" "b14" {
  bucket = "n14"
}

resource "aws_s3_bucket_acl" "c14" {
  bucket = aws_s3_bucket.b14.id
  access_control_policy {
    grant {
      permission = "READ"
      grantee {
        uri = "http://acs.amazonaws.com/groups/global/AllUsers"
        type = "Group"
      }
    }
  }
}

resource "aws_s3_bucket_public_access_block" "x14_0" {
  bucket = aws_s3_bucket.b14.id
  block_public_acls = true
}

resource "aws_s3_bucket" "b15" {
  bucket = "n15"
}

resource "aws_s3_bucket_acl" "c15" {
  bucket = aws_s3_bucket.b15.id
  access_control_policy {
    grant {
      permission = "READ"
      grantee {
        uri = "http://acs.amazonaws.com/groups/global/AllUsers"
        type = "Group"
      }
    }
  }
}

resource "aws_s3_bucket_public_access_block" "x15_0" {
  bucket = aws_s3_bucket.b15.id
  block_public_acls = false
}

resource "aws_s3_bucket" "b16" {
  bucket = "n16"
}

resource "aws_s3_bucket_acl" "c16" {
  bucket = aws_s3_bucket.b16.id
  access_control_policy {
    grant {
      permission = "READ"
      grantee {
        uri = "http://acs.amazonaws.com/groups/global/AllUsers"
        type = "Group"
      }
    }
  }
}

resource "aws_s3_bucket_policy" "x16_0" {
  bucket = aws_s3_bucket.b16.id
  policy = jsonencode({"Statement": [{"Effect": "Deny", "Principal": "*", "Action": "s3:*", "Resource": "*", "Condition": {"Bool": {"aws:SecureTransport": "false"}}}]})
}

resource "aws_s3_bucket" "b17" {
  bucket = "n17"
}

resource "aws_s3_bucket_acl" "c17" {
  bucket = aws_s3_bucket.b17.id
  acl = "public-read"
}

resource "aws_s3_bucket_policy" "x17_0" {
  bucket = aws_s3_bucket.b17.id
  policy = data.aws_iam_policy_document.d.json
}

resource "aws_s3_bucket" "b18" {
  bucket = "n18"
}

resource "aws_s3_bucket_acl" "c18" {
  bucket = aws_s3_bucket.b18.id
  acl = "public-read"
}

resource "aws_s3_bucket_policy" "x18_0" {
  bucket = aws_s3_bucket.b18.id
  policy = "text"
}

data "aws_iam_policy_document" "d" {
  statement {
    effect = "Deny"
    actions = ["s3:*"]
    resources = ["*"]
  }
}
