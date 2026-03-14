# Prefixes

- S3 object prefixes are strings that proceed the object filename and is part of the Object key name

Since all objects in a bucket are stored in a flat-structured hierarchy

A prefix uses the forward slash as a delimitator to group similar data, similar to directories or subdirectories. Prefixes are not true folders

- Max length of 1024 bytes

```sh
aws s3 mb s3://prefixes-fun-nhnvrr-123
```

```sh
aws s3api put-object --bucket
```
