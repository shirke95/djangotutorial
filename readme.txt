s3 bucket policy
{
    "Version": "2012-10-17",		 	 	 
    "Statement": [
        {
            "Sid": "PublicReadGetObject",
            "Effect": "Allow",
            "Principal": "*",
            "Action": ["s3:GetObject"],
            "Resource": ["arn:aws:s3:::<your-bucket-name>/*"]
        }
    ]
}

📦 Install chart
helm install djangotutorial .\helm

🔄 Upgrade
helm upgrade djangotutorial ..\helm

🗑️ Uninstall
helm uninstall djangotutorial