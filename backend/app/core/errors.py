from typing import Any

from fastapi import HTTPException, status


class AppException(HTTPException):
    """Base application HTTP exception with structured error code."""

    def __init__(
        self,
        status_code: int,
        code: str,
        message: str,
        details: dict[str, Any] | None = None,
    ) -> None:
        self.code = code
        self.message = message
        self.details = details
        super().__init__(
            status_code=status_code,
            detail={
                "code": code,
                "message": message,
                "details": details,
            },
        )


class UnauthorizedException(AppException):
    def __init__(self, message: str = "Authentication required", code: str = "UNAUTHORIZED") -> None:
        super().__init__(status_code=status.HTTP_401_UNAUTHORIZED, code=code, message=message)


class ForbiddenException(AppException):
    def __init__(self, message: str = "Operation not permitted", code: str = "FORBIDDEN") -> None:
        super().__init__(status_code=status.HTTP_403_FORBIDDEN, code=code, message=message)


class ConflictException(AppException):
    def __init__(self, message: str, code: str = "CONFLICT") -> None:
        super().__init__(status_code=status.HTTP_409_CONFLICT, code=code, message=message)


class NotFoundException(AppException):
    def __init__(self, message: str, code: str = "NOT_FOUND") -> None:
        super().__init__(status_code=status.HTTP_404_NOT_FOUND, code=code, message=message)
