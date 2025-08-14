from typing import List
from sentence_transformers import SentenceTransformer
import numpy as np

class SortService:
    def __init__(self):
        self.embedding_model = SentenceTransformer("all-miniLM-L6-v2")
    def search_sort(self,query:str,search_results : List[dict]):
        try:
            query_embedding = self.embedding_model.encode(query)
            result_score = []
            for result in search_results:
                content = result.get('content')
                if not content:
                    continue
                result_embedding = self.embedding_model.encode(content)
                similarity = float(np.dot(query_embedding,result_embedding)/((np.linalg.norm(query_embedding))*(np.linalg.norm(result_embedding))))

                result['similarity_score'] = similarity

                if similarity > 0.3:
                    result_score.append(result)
            
            return sorted(result_score,key = lambda x:x['similarity_score'],reverse=True)
        except Exception as e:
            print(e)
