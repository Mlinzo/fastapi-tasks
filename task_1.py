from fastapi import FastAPI, Depends
from sqlalchemy import create_engine
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import sessionmaker, Session

SQLALCHEMY_DATABASE_URL = "sqlite:///./test.db"
engine = create_engine(SQLALCHEMY_DATABASE_URL, pool_size=5, max_overflow=5)
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)
Base = declarative_base()

app = FastAPI()

Base.metadata.create_all(bind=engine)


def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()


# этот роут вызывает 15 пользователей одновременно
# 10 пользователей получают ответ за 30 секунд, остальные 5 получают ответ за минуту
# Почему?
@app.get("/complex-query")
def execute_complex_query(db: Session = Depends(get_db)):
    # здесь выполняется долгий запрос (30 секунд)
    ...
