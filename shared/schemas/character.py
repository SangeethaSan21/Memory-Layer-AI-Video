"""
Character schema - shared between backend and workers
"""
from pydantic import BaseModel, Field
from typing import Optional, List
from datetime import datetime


class CharacterMemory(BaseModel):
    """Character entity in memory layer"""
    
    name: str
    species: Optional[str] = None
    breed: Optional[str] = None
    full_description: str = ""
    
    # Visual
    default_clothing: dict = Field(default_factory=dict)
    accessories: List[str] = Field(default_factory=list)
    
    # References
    lora_url: Optional[str] = None
    reference_images: List[str] = Field(default_factory=list)
    
    # Metadata
    created_at: datetime = Field(default_factory=datetime.now)
    appearances_count: int = 0
    
    class Config:
        arbitrary_types_allowed = True
