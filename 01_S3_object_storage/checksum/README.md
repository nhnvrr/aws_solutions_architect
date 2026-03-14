# Checksums

## Create a new S3 bucket

```md
aws s3 mb s3://checksums-fun-nhnvrr-123
```

## Create a file that will we do a checksum on

```md
echo "Hello World" > myfile.txt
```

## Get a checksum of a file for md5

md5sum myfile.txt

### Output

e59ff97941044f85df5297e1c302d260  myfile.txt

## Upload our file and look at its etag

```md
aws s3 cp myfile.txt s3://checksums-fun-nhnvrr-123
aws s3api head-object --bucket checksums-fun-nhnvrr-123 --key myfile.txt
```

## Upload a file with a different kind of checksum

```sh
sha1sum myfile.txt  

aws s3api put-object \
--bucket="checksums-fun-nhnvrr-123" \
--key="myfile.txt" \
--body="myfile.txt" \
--checksum-algorithm="SHA1" \
--checksum-sha1="NjQ4YTZhNmZmZmZkYWEwYmFkYjIzYjhiYWY5MGI2MTY4ZGQxNmIzYQ=="
```

```sh
crc32 myfile.txt

aws s3api put-object \
--bucket="checksums-fun-nhnvrr-123" \
--key="myfilecrc32.txt" \
--body="myfile.txt" \
--checksum-algorithm="CRC32" \
--checksum-crc32="b095e5e3"
```
