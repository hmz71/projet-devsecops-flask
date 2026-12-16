from app import app


def test_index():
    res = app.test_client().get("/")
    assert res.status_code == 200
    assert res.get_json()["message"] == "Hello from Flask"


def test_healthz():
    res = app.test_client().get("/healthz")
    assert res.status_code == 200
    assert res.get_json() == {"status": "ok"}


def test_hello():
    res = app.test_client().get("/hello/enric")
    assert res.status_code == 200
    assert res.get_json() == {"message": "Bonjour enric"}


def test_hello_autre_nom():
    res = app.test_client().get("/hello/hamza")
    assert res.get_json()["message"] == "Bonjour hamza"
    

def test_qui_echoue():
    assert 1 + 1 == 3

