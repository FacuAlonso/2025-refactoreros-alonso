# Ingenieria del Software II - Template
 
![GHA Status](https://github.com/FacuAlonso/2025-refactoreros-alonso/actions/workflows/GHA.yml/badge.svg)
[![Coverage Status](https://coveralls.io/repos/github/FacuAlonso/2025-refactoreros-alonso/badge.svg?branch=master)](https://coveralls.io/github/FacuAlonso/2025-refactoreros-alonso?branch=master)

Development: [![Coverage Dev](https://coveralls.io/repos/github/FacuAlonso/2025-refactoreros-alonso/badge.svg?branch=development)](https://coveralls.io/github/FacuAlonso/2025-refactoreros-alonso?branch=development)

## Metacello

```smalltalk
Metacello new
    baseline: 'IngSoft2';
    githubUser: 'FacuAlonso'
        project: '2025-refactoreros-alonso'
        commitish: 'master'
        path: 'repository';
    load: 'development'.
```
