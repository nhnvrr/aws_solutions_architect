# S3

## What is Object Storage (Object-based Storage)

Object storage is a data storage architecture that manages data as objects as opposed to other
storage architectures.

- S3 provides you with _unlimited storage_
- You don't need to think about the underlying infrastructure
- The S3 Console provides an interface for you to upload and access your data

### S3 Object

- Objects contain your data. They are like files
- Object may consist of:
  - Key: this is the name of the object
  - Value: the data itself made up of a sequence of bytes
  - VersionID: when versioning enabled, the version of object
  - Metadata: additional information attached to the object

### S3 Bucket

- Buckets hold objects. Buckets can also have folders which in turn hold objects

- S3 is a universal namespace so bucket name must be unique (like having a domain name)

> You can store an individual object from 0 bytes to 5 Terabytes in size

### S3 AWS_CLI common operations

- Create a bucket:
  - Every name must be unique
  - ACLs disabled?
  - Block all public access
  - Bucket versioning
  - Also have tags but there are optional
  - Default encryption (You can not turn it off)
    - Server-side encryption with S3 managed keys
  - Defined region

- Upload files

#### We can use aws cli tools to interact with aws

> for --query flag we use JMESPath to work with json or use jq for something

> for script we need to add the chmod u+x /scripts
