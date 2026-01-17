from typing import List 
from sentence_transformers import SentenceTransformer
import numpy as np 


class SortSourceService:
    def __init__(self):
        self.embedding_model = SentenceTransformer("all-MiniLM-L6-v2")

    def sort_sources(self , query:str , search_results:List[dict]):
        relevent_docs = []
        query_embedding = self.embedding_model.encode(query)

        for res in search_results:
            text = res.get("content")

            # 🚨 REQUIRED SAFETY CHECK
            if not text or not isinstance(text, str):
                continue

            res_embedding = self.embedding_model.encode(text) 

            similarity = float(np.dot(query_embedding , res_embedding) / (
                np.linalg.norm(query_embedding) * np.linalg.norm(res_embedding)
            ))
            res['relevance_score'] = similarity 

            if similarity > 0.3:
                relevent_docs.append(res)

        return sorted(relevent_docs, key = lambda x: x['relevance_score'] , reverse = True)




