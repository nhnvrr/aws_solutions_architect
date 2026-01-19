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

##### S3 Bucket Overview

- S3 bucket naming rules, how we have to our name bucket
- S3 bucket restrictions and limitations, what we can and can not do with buckets
- S3 bucket types, two types flat (general purpose) and directory
- S3 bucket folders, has virtual folders for general purpose
- Bucket versioning, how we can version of all objects
- Bucket encryption, how we can encrypt the contents of bucket
- Static Website Hosting, how we can let our buckets host websites

> S3 is globally available service but when you create a bucket you specify a **region**

### S3 Bucket Naming Rules

- S3 Buckets Names are similar to valid URL rules, this is because S3 bucket names are
  used to form URL links to perform various HTTPs operations.

https://_myexamplebucket_.s3.amazonaws.com/photo.jpg

- Length: bucket names must ne 3 - 63 characters long
- Characters: only lowercase letters, numbers, dots (.), and hyphens (-) are allowed
- Start and End: they must begin and end with a letter or number
- Adjacent Periods: no tow adjacent periods are allowed
- IP Address Format: names can not be formatted as IP addresses
- Restricted Prefixes: can not start with xn--, sthree- or sthree-configurator
- Restricted Suffixes: can not end with -s3alias or --ol-s3, reserved for access point alias names
- Uniqueness: must be unique across all AWS accounts in all AWS regions within a partition
- Exclusivity: a name can not be reused in the same partition until de original bucket is deleted
- Transfer Accelaration: buckets used with S3 Transfer Accelaration can not have dots in their names

### S3 Bucket restrictions and limitations

- You can create by default 100 buckets
- You can create a service request to increase to 1000 buckets
- You need to empty a bucket first before you can delete it
- No max bucket size and no limit to the number of objects in a bucket
- Files can be between 0 and 5 TBs
- Files larger than 100 MB should use multi part upload
- S3 fro AWS outposts has limits
- Get, Put, List and Delete operations are designed for high availability
- Create, Delete or configuration operations should be run less often

### S3 Bucket Types

- General purpose buckets
  - Organizes data in a flat hierarchy
  - The original S3 bucket type
  - Recommended for most use cases
  - Used with all storage classes except can not be used with S3 Express One Zone storage class
  - There are not prefix limits
  - There is a default limit of 100 general buckets per account

- Directory buckets
  - Organized data folder hierarchy
  - Only to be used with **S3 Express One Zone storage class**
  - Recommended when you need single-digit milisecond performance on PUT and GET
  - Individual directories can scale horizontally
  - There is a default limit of 10 diretory buckets per account

### S3 Bucket Folder

> There are not real folders

When you create a folder in S3 Console Amazon S3 creates a zero-byte S3 Object with a name
that ends in a forward slash _example/_ and assing the type **folder**

- S3 Folders are not their own independent identities but just S3 Objects
- S3 Folders do not include metadata, permissions
- S3 Folders do not contain anything. they can not be full or empty
- S3 Folders are not moved, S3 objects containing the same prefix are renamed

### S3 Object Overview

- S3 Objects are resources that represent data and is _not infrastructure_
- Etags: a way to detect when the contents of an object has changed
  without download the contents
- Checksums: ensures the integrity of a files being uploaded or downloaded
- Object Prefixes: simulates file-system folders in a flat hierarchy
- Object Metadata: attach data alongside the content, to describe the contents of the data
- Object tags: benefits resource tagging but at the object level
- Object Locking: make data files immutable
- Object Versioning: have multiple versions of a data file
