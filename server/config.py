from dotenv import load_dotenv 
from pydantic_settings import BaseSettings 

load_dotenv()

class Settings(BaseSettings):
    TAVIALY_API_KEY:str = ""
    GEMINI_API_KEYS:str = ""