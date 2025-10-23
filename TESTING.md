# Testing Guide

## Running Tests

### All Tests
```bash
cd insightcare-backend
pytest
```

### With Coverage
```bash
pytest --cov=app --cov-report=html --cov-report=term
```

View coverage report at `htmlcov/index.html`

### Specific Test Files
```bash
# Authentication tests
pytest tests/test_auth.py

# Diagnosis tests
pytest tests/test_diagnosis.py

# Health check tests
pytest tests/test_health.py
```

### Specific Test Classes
```bash
pytest tests/test_auth.py::TestUserRegistration
pytest tests/test_auth.py::TestUserLogin
```

### Specific Test Methods
```bash
pytest tests/test_auth.py::TestUserRegistration::test_register_success
```

### Verbose Output
```bash
pytest -v
```

### Stop on First Failure
```bash
pytest -x
```

## Test Structure

- `tests/conftest.py` - Test fixtures and configuration
- `tests/test_auth.py` - Authentication endpoint tests
- `tests/test_diagnosis.py` - Diagnosis endpoint tests
- `tests/test_health.py` - Health check tests

## Test Coverage Goals

- **Target**: 80%+ code coverage
- **Current**: Run `pytest --cov=app` to check
