# Git Workflow Guide

## Overview

This document outlines the Git workflow and best practices for this DevOps project.

## Branching Strategy

We follow the **GitFlow** branching model:

### Branch Types

1. **main** - Production-ready code
   - Always deployable
   - Protected branch
   - Requires pull request reviews

2. **dev** - Development integration branch
   - Integration point for features
   - Regularly merged to main
   - Used for staging deployments

3. **feature/** - Feature development branches
   - Created from dev branch
   - Merged back to dev via pull request
   - Naming convention: `feature/description-of-feature`

4. **hotfix/** - Emergency production fixes
   - Created from main branch
   - Merged to both main and dev
   - Naming convention: `hotfix/description-of-fix`

## Workflow Steps

### Starting a New Feature

```bash
# Switch to dev branch and pull latest changes
git checkout dev
git pull origin dev

# Create and switch to feature branch
git checkout -b feature/user-authentication

# Work on your feature...
# Make commits with descriptive messages
git add .
git commit -m "feat: add user authentication middleware"

# Push feature branch
git push origin feature/user-authentication
```

### Creating a Pull Request

1. Push your feature branch to GitHub
2. Navigate to the repository on GitHub
3. Click "New Pull Request"
4. Select base branch (usually `dev`)
5. Add descriptive title and description
6. Request reviewers
7. Wait for approval and merge

### Merging to Main

```bash
# After feature is merged to dev, create PR from dev to main
# This should be done regularly (weekly/bi-weekly)

# Switch to main and pull latest
git checkout main
git pull origin main

# Merge dev branch (via pull request on GitHub)
# Tag the release
git tag -a v1.0.0 -m "Release version 1.0.0"
git push origin v1.0.0
```

## Commit Message Convention

We follow [Conventional Commits](https://www.conventionalcommits.org/):

### Format
```
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

### Types
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting, etc.)
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks

### Examples
```bash
feat: add Docker configuration for web service
fix: resolve memory leak in user service
docs: update API documentation
style: format code according to ESLint rules
refactor: extract common utilities to shared module
test: add unit tests for authentication service
chore: update dependencies to latest versions
```

## Pull Request Guidelines

### Before Creating a PR

- [ ] Code is tested locally
- [ ] All tests pass
- [ ] Code follows project style guidelines
- [ ] Documentation is updated if needed
- [ ] Commit messages follow convention

### PR Description Template

```markdown
## Description
Brief description of changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Testing
- [ ] Unit tests pass
- [ ] Integration tests pass
- [ ] Manual testing completed

## Checklist
- [ ] Code follows style guidelines
- [ ] Self-review completed
- [ ] Documentation updated
- [ ] No merge conflicts
```

## Code Review Process

### For Authors
1. Create clear, focused PRs
2. Provide detailed descriptions
3. Respond to feedback promptly
4. Make requested changes
5. Resolve merge conflicts

### For Reviewers
1. Review within 24-48 hours
2. Provide constructive feedback
3. Check for:
   - Code quality and style
   - Security issues
   - Performance implications
   - Test coverage
   - Documentation

## Release Process

### Version Numbering
We use [Semantic Versioning](https://semver.org/):
- MAJOR.MINOR.PATCH (e.g., 1.2.3)
- MAJOR: Breaking changes
- MINOR: New features (backward compatible)
- PATCH: Bug fixes (backward compatible)

### Release Steps
1. Merge dev to main via pull request
2. Create and push git tag
3. Update CHANGELOG.md
4. Deploy to production
5. Create GitHub release with notes

```bash
# Create release tag
git tag -a v1.2.0 -m "Release v1.2.0: Add user management features"
git push origin v1.2.0

# Create release branch for maintenance (if needed)
git checkout -b release/v1.2.0
```

## Troubleshooting

### Common Issues

**Merge Conflicts**
```bash
# Pull latest changes from target branch
git checkout dev
git pull origin dev

# Rebase your feature branch
git checkout feature/my-feature
git rebase dev

# Resolve conflicts and continue
git add .
git rebase --continue
```

**Accidentally Committed to Wrong Branch**
```bash
# Move commits to correct branch
git checkout correct-branch
git cherry-pick <commit-hash>

# Remove from wrong branch
git checkout wrong-branch
git reset --hard HEAD~1
```

## Best Practices

1. **Keep commits atomic** - One logical change per commit
2. **Write descriptive commit messages** - Explain what and why
3. **Use branches for all changes** - Never commit directly to main
4. **Review your own code first** - Self-review before requesting others
5. **Keep PRs small and focused** - Easier to review and merge
6. **Update documentation** - Keep docs in sync with code changes
7. **Test before pushing** - Ensure code works locally
8. **Use meaningful branch names** - Clear and descriptive

## Resources

- [Git Documentation](https://git-scm.com/doc)
- [GitHub Flow](https://guides.github.com/introduction/flow/)
- [Conventional Commits](https://www.conventionalcommits.org/)
- [Semantic Versioning](https://semver.org/)
