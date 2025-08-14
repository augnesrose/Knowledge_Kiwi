from config import Settings
from tavily import TavilyClient
import trafilatura


settings=Settings()

client = TavilyClient(api_key=settings.TAVILY_API_KEY)




class SearchService:
    def web_search(self,query):
        try:
            result = []
            responses = client.search(query,max_results=10)
            responses = responses.get('results',[])
            # print(responses)
            for response in responses:
                downloaded = trafilatura.fetch_url(response.get("url"))
                content = trafilatura.extract(downloaded,include_comments=False)
                result.append({"title":response.get('title',""),"url":response.get('url'),"content":content})
            return result
        except Exception as e:
            print("Error :", e)

        
        
