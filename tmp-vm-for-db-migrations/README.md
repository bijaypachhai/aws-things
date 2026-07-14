# Temporary EC2 instance for Private RDS Database Migrations

This directory spuns up private EC2 instance on pre-existing VPC. The VPC contains private RDS Database instance and we will run migrations to the database from this EC2 instance. The EC2 instance itself will be private and only accessible through AWS System Manager Session Manager.
