import google.generativeai as genai
from config import Settings

settings = Settings()
class LLMService:
    def __init__(self):
        genai.configure(api_key= settings.GEMINI_API_KEY)
        self.model = genai.GenerativeModel("gemini-2.0-flash-exp")

    def generate_llm_response(self,query:str,search_result:list[dict]):
        context_prompt = "/n/n".join([
            f"Source({i+1})=> {result['url'] }: {result['content']}"
            for i,result in enumerate(search_result)
        ])
        full_prompt = f"""
            You are an advanced AI system. You are provided with two inputs:  

            Context from web search: {context_prompt}  
            Query: {query}  

            Your task:  
            1. Carefully read and analyze the given context.  
            2. Use ONLY the provided context to answer the query, unless absolutely necessary to add minimal factual knowledge for clarity or completeness.  
            3. Provide a comprehensive, well-structured, and detailed response.  
            4. Ensure all statements are accurate and directly supported by the context.  
            5. Where applicable, cite sources from the provided context clearly and appropriately.  
            6. Think and reason step-by-step before answering.  
            7. Do NOT guess or fabricate information. If the context does not contain enough information, explicitly state that.  

            Output format:  
            - **Direct Answer:** Provide the main answer clearly.  
            - **Detailed Explanation:** Break down reasoning and details based on the context.  
            - **Citations:** Use inline citations like (Source: [Title/Link]) whenever you refer to a part of the context.  

            Remember: Accuracy, completeness, and reliance on the provided context are top priority.
        """

        response = self.model.generate_content(full_prompt,stream = True)
        for chunk in response:
            yield chunk.text
        
