# S3 Object Metadata

## What is metadata?

> Metada provides information about other data but not the contents itself

## Usefull for

- Categorizing and organizing data
- Providing contents about data

> Amazon S3 allow you to attach metadata to S3 Objects at anytime

- Can be either

1. System defined
2. User defined

> Resource Tags and Object tags are similar to Metadata but tags are intended to provide information about cloud resources and not the contents of the object

### System Defined Metadata

> System Defined Metadata is data that only Amazon can control User's usually cannot set their values for these metadata value

- Content-Type -> image/jpeg
- Cache-Control -> max-age=3600, must-revalidate
- Content-Disposition -> attachment, filename='example.pdf'
- Content-Encoding -> gzip
- Content-Language -> en-US
- Expires -> Thu, 01 Dec 2030 16:00:00 GMT
- X-amz-website-redirection-location -> new-page.html

Some system defined metadate can be modified by the user eg. Content Type

---

### User Defined Metadata

> Is set by the user and must start with x-amz-meta-

#### Access and Security

- x-amz-meta-encryption: "AES-256"
- x-amz-meta-access-level: "confidential"
- x-amz-meta-expiration-date: "2026-01-01"

#### Media File

- x-amz-meta-camera-model: "Canon EOS 5D"
- x-amz-meta-photo-taken-on: "2024-10-10"
- x-amz-meta-location: "Buenos Aires"

#### Custom Application

- x-amz-meta-app-version: "2.4.1"
- x-amz-meta-data-imported: "2019-09-12"
- x-amz-meta-source: "CRM System"

---

## Usage

### Create bucket

```sh
aws s3 mb s3://metadata-fun-nhnvrr-1234
```

### Create new file

```sh
echo "Hello World" > hello.txt
```

### Upload file with metadata

```sh
aws s3api put-object --bucket metadata-fun-nhnvrr-1234 --key hello.txt --body hello.txt --metadata Planet=Mars
```

### Get Metadata through head object

```sh
aws s3api head-object --bucket metadata-fun-nhnvrr-1234 --key hello.txt
```
