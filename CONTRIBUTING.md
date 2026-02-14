# Contributing to MSWD Laguna

Thank you for your interest in contributing to the MSWD Laguna project!

## Development Setup

1. Fork the repository
2. Clone your fork
3. Create a feature branch
4. Make your changes
5. Submit a pull request

## Code Standards

### Python (Backend)

- Follow PEP 8 style guide
- Use type hints
- Write docstrings for functions/classes
- Format code with Black
- Lint with flake8
- Test coverage > 80%

Example:
```python
async def get_user_by_id(user_id: int) -> Optional[User]:
    """
    Retrieve user by ID
    
    Args:
        user_id: User's unique identifier
    
    Returns:
        User object if found, None otherwise
    """
    # Implementation
```

### TypeScript (Frontend)

- Use TypeScript strict mode
- Follow React best practices
- Functional components with hooks
- Proper type definitions
- No `any` types (use `unknown` if needed)

Example:
```typescript
interface UserProps {
  user: User
  onUpdate: (user: User) => void
}

export const UserProfile: React.FC<UserProps> = ({ user, onUpdate }) => {
  // Implementation
}
```

### Git Commit Messages

Follow conventional commit format:

```
type(scope): description

[optional body]

[optional footer]
```

Types:
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes
- `refactor`: Code refactoring
- `test`: Test additions/changes
- `chore`: Build/config changes

Examples:
```
feat(auth): add two-factor authentication
fix(api): resolve user registration validation error
docs(readme): update installation instructions
```

## Pull Request Process

1. **Create Feature Branch**
   ```bash
   git checkout -b feat/your-feature-name
   ```

2. **Make Changes**
   - Write clean, documented code
   - Add tests for new features
   - Update documentation

3. **Test Your Changes**
   ```bash
   # Backend tests
   cd backend
   pytest tests/ -v

   # Frontend tests
   cd frontend
   npm run test
   ```

4. **Commit Changes**
   ```bash
   git add .
   git commit -m "feat(module): description"
   ```

5. **Push to Your Fork**
   ```bash
   git push origin feat/your-feature-name
   ```

6. **Create Pull Request**
   - Use descriptive title
   - Explain what and why
   - Reference related issues
   - Add screenshots if UI changes

## Code Review Process

- All PRs require at least one review
- Address reviewer feedback
- Keep PRs focused and small
- Update based on feedback

## Testing Guidelines

### Backend Tests

```python
import pytest
from app.services.user_service import UserService

@pytest.mark.asyncio
async def test_create_user(db_session):
    """Test user creation"""
    service = UserService(db_session)
    user_data = {...}
    user = await service.create(user_data)
    assert user.email == user_data["email"]
```

### Frontend Tests

```typescript
import { render, screen } from '@testing-library/react'
import { UserProfile } from './UserProfile'

describe('UserProfile', () => {
  it('renders user information', () => {
    const user = { name: 'John Doe', email: 'john@example.com' }
    render(<UserProfile user={user} />)
    expect(screen.getByText('John Doe')).toBeInTheDocument()
  })
})
```

## Documentation

- Update README if needed
- Add API documentation for new endpoints
- Document complex logic
- Update CHANGELOG

## Security

- Never commit secrets or API keys
- Validate all user inputs
- Use parameterized queries
- Follow OWASP guidelines
- Report security issues privately

## Questions?

- Open an issue for bugs
- Start a discussion for features
- Email: dev@mswdlaguna.gov.ph

## License

By contributing, you agree that your contributions will be licensed under the project's license.
