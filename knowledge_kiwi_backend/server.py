from fastapi import FastAPI, WebSocket
from pydantic_file.chatSchema import ChatModel
from services.services_used import SearchService
from services.sort_service import SortService
from services.llm_service import LLMService
import asyncio
app = FastAPI()

# @app.get("/sayHello")
# def sayHello():
#     return "Hello User"

search_service = SearchService()
sort_service = SortService()
llm_service = LLMService()


@app.websocket("/ws/chat")
async def websocket_chat_endpoint(websocket:WebSocket):
    await websocket.accept()

    try:
        await asyncio.sleep(0.1)
        data = await websocket.receive_json()
        print(data)
        query = data.get("query")
        print(query)
        if not query:
            raise ConnectionError("Error Occured")
        search_result = search_service.web_search(query)
        print(search_result)
        sorted_result = sort_service.search_sort(query,search_result)
        print(sorted_result)
        await asyncio.sleep(0.1)
        await websocket.send_json({
            'type': 'search_result',
            'data': sorted_result
        })
        print("Hi")
        for chunk in llm_service.generate_llm_response(query,sorted_result):
            await asyncio.sleep(0.1)
            await websocket.send_json({
            'type': 'content',
            'data': chunk
        })
    except:
        print("Unexpected error occured")
    finally:
        await websocket.close()

@app.post("/chat")
def chatModel(body : ChatModel):
    search_result = search_service.web_search(body.query)
    print("Search Result" , search_result)
    sorted_result = sort_service.search_sort(body.query,search_result)
    print("Sorted result",sorted_result)
    response = llm_service.generate_llm_response(body.query,sorted_result)
    return response
    