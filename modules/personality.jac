import from byllm { Model }
# glob llm = Model(model_name="gpt-4o");
glob llm = Model(provider="groq", model_name="llama-3.1-70b-instruct");

enum Personality {
    INTROVERT,
    EXTROVERT,
    AMBIVERT
}

def get_personality(name: str) -> Personality by llm();

with entry {
    name = "Albert Einstein";
    result = get_personality(name);
    print(f"{result} detected for {name}");
}