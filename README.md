# FpML

FpML® (Financial products Markup Language) is the open source XML standard for electronic dealing and processing of OTC derivatives. It establishes the industry protocol for sharing information on, and dealing in, financial derivatives and structured products. The standard is developed under the auspices of ISDA, using the ISDA derivatives documentation as the basis. As a true open standard, the standards work is available to all at no cost and open to contribution from all. There is no membership requirement. (See the FpML license.) The standard evolution and development is overseen and managed by the FpML Standards committee, following W3C rules of operations guidelines. The following diagram illustrates the scope of the FpML specification in relation to various dimensions such as technology, industry coverage, governing bodies, and implementation activities.

## Requirements

- Java 8
- Docflex
- XmlSpy
- LibreOffice

## Usage examples

### Generate the standard

```shell
do-all [all|master|<view>] [intro|xref|schema|misc|nocopy]
```

This process will generate the schema and examples and will generate the business documentation. If the viewname is not specified, it will generate documentation for all views; otherwise it will do only the specified view.

### Validate the standard

```shell
check
```

Validate every example in the xml folder against the schema of its view. It also includes schema syntax validation. Regarding the schemas, it detects circular dependencies, unused schema files, and validates the schema files individually.

### Generate the coding schemes

```shell
do-scheme-files
```

Generates the coding scheme files

```shell
scheme-html
```

Generates the coding scheme html documentation

## Contribution Process

Before making a contribution, please take the following steps:

1. Check whether there's already an open issue related to your proposed contribution. If there is, join the discussion and propose your contribution there.
2. If there isn't already a relevant issue, create one, describing your contribution and the problem you're trying to solve.
3. Respond to any questions or suggestions raised in the issue by other participants.
4. Clone the project repository.
5. Prepare your proposed contribution in a feature branch from develop.
6. Submit a pull request back to develop.

### Roles

The project community consists of Contributors and Maintainers:

- A **Contributor** is anyone who submits a contribution to the project. (Contributions may include code, issues, comments, documentation, media, or any combination of the above.)
- A **Maintainer** is a Contributor who, has been given write access to project repositories and may merge approved contributions. The maintainer role is designated by ISDA members.

### Contribution Rules

- All contributions MUST be submitted as pull requests, including contributions by Maintainers.
- All pull requests SHOULD be reviewed by a Maintainer (other than the Contributor) before being merged.
- After a review period, if no Maintainer has an objection to the pull request, any Maintainer MAY merge it.