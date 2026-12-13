from fastapi import FastAPI
from typing import Optional

from pydantic import BaseModel

app = FastAPI()

@app.get('/')
async def read_root():
    return {"message": "Hello World"}

# Path Parameter
# @app.get('/greet/{name}')
# async def greet_name(name:str) -> dict:
#     return {"message": f"Hello {name}"}

# Query Parameter
# @app.get('/greet')
# async def greet_name(name:str) -> dict:
#     return {"message": f"Hello {name}"}

# Path and Query Parameter
# @app.get('/greet/{name}')
# async def greet_name(name:str,age:int) -> dict:
#     return {"message": f"Hello {name}", "age": age}

# Option Query Parameter
@app.get('/greet')
async def greet_name(name:Optional[str]="User", age:int=0) -> dict:
    return {"message": f"Hello {name}", "age": age}

class PatientCreateModel(BaseModel):
    name: str
    address: str

@app.post('/patient')
async def create_book(book_data:PatientCreateModel):
    return {
        "name": book_data.name,
        "address": book_data.address
    }
