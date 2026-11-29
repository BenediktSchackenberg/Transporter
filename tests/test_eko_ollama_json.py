"""Ollama-500 bei kaputtem Tool-JSON darf die KI nicht in eine Fehlerschleife schicken."""
import io
import json
import sys
import unittest
import urllib.error
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools" / "eko"))
import eko_ollama


class Response:
    def __init__(self, payload):
        self.payload = json.dumps(payload).encode()

    def __enter__(self):
        return self

    def __exit__(self, *_):
        return False

    def read(self):
        return self.payload


class JsonToolFallbackTest(unittest.TestCase):
    def test_estate_choice_text_key_is_mapped_only_when_unique(self):
        choices = [
            {"art": "turm", "feld": 0, "zweck": "Wachturm"},
            {"art": "turm", "feld": 2, "zweck": "Wachturm"},
        ]
        self.assertEqual(eko_ollama.estate_choice_index("turm_feld_0", choices), 0)
        self.assertEqual(eko_ollama.estate_choice_index("1", choices), 1)
        self.assertEqual(eko_ollama.estate_choice_index("Wachturm", choices), -1)

    def test_contract_choice_uses_fresh_visible_ids(self):
        agent = object.__new__(eko_ollama.Agent)
        agent.args = SimpleNamespace(rolle="unternehmer")
        agent._opening_foundation = agent._opening_hall = agent._opening_home = agent._opening_freight = False
        agent._passive_streak = 0
        sent = []
        agent.world = SimpleNamespace(
            observe=lambda: {"meine_firma": {"transportchancen": [{"contract_id": "A581", "vehicle_id": 2,
                                                                    "deckungsbeitrag_geschaetzt": 927}]}},
            act=lambda typ, data: sent.append((typ, data)) or {"ok": True, "msg": "angenommen"})
        result = agent.call_tool("contract_choice", {"candidate": 0})
        self.assertTrue(result["ok"])
        self.assertEqual(result["gewaehlt"]["contract_id"], "A581")
        self.assertEqual(sent, [("Firma", {"aktion": {"action": "accept_contract", "contract_id": "A581", "vehicle_id": 2}})])
        self.assertFalse(agent.call_tool("contract_choice", {"candidate": 2})["ok"])
        self.assertEqual(len(sent), 1)

    def test_founding_does_not_force_first_freight_or_hide_company_planning(self):
        agent = object.__new__(eko_ollama.Agent)
        agent.args = SimpleNamespace(rolle="unternehmer")
        sent = []
        agent.world = SimpleNamespace(act=lambda typ, data: sent.append((typ, data)) or {"ok": True})
        agent.observation_status({"ok": True, "meine_firma": {
            "siedlung": {"betriebshof": True, "buergeramt": True, "fertige_wohnhaeuser": 1},
            "lieferungen": 0, "meine_auftraege": [], "transportchancen": [{"contract_id": "A42", "vehicle_id": 1}],
            "dispositionsvorgaben": {"von_dir_gesetzt": False}}})
        self.assertIn("company_plan", [tool["name"] for tool in agent.model_tools()])
        self.assertTrue(agent.call_tool("company_plan", {"ziel": "Stadtbaustoffe liefern", "schritte": ["Auftrag wählen"]})["ok"])
        self.assertEqual(sent[0][1]["aktion"]["action"], "set_plan")
        agent.observation_status({"ok": True, "meine_firma": {
            "siedlung": {"betriebshof": True, "buergeramt": True, "fertige_wohnhaeuser": 1},
            "lieferungen": 1, "meine_auftraege": [], "transportchancen": [],
            "dispositionsvorgaben": {"von_dir_gesetzt": True}}})
        self.assertIn("company_plan", [tool["name"] for tool in agent.model_tools()])

    def test_invalid_native_tool_call_uses_structured_json_and_stays_there(self):
        agent = object.__new__(eko_ollama.Agent)
        agent.args = SimpleNamespace(rolle="unternehmer", anbieter="ollama", model="local-test",
                                     ollama="http://127.0.0.1:11435", ctx=16384, think=False, name="Greta")
        agent._opening_foundation = agent._opening_hall = agent._opening_home = agent._opening_freight = False
        agent._passive_streak = 0
        agent.urgency = 0
        agent.log = io.StringIO()
        requests = []

        def urlopen(request, timeout):
            body = json.loads(request.data)
            requests.append(body)
            if "tools" in body:
                raise urllib.error.HTTPError(request.full_url, 500, "error", {}, io.BytesIO(
                    b'{"error":"llama-server returned invalid tool call arguments for \\"act\\": unexpected end of JSON input"}'))
            return Response({"message": {"content": '{"tool":"act","arguments":{"type":"LKW","data":{"ziel":[202,269]}}}'}})

        messages = [{"role": "system", "content": "System"}, {"role": "user", "content": "Fahre zum Bauplatz"}]
        with patch.object(eko_ollama.urllib.request, "urlopen", side_effect=urlopen):
            first = agent.chat(messages)
            second = agent.chat(messages)
        self.assertEqual(first["tool_calls"][0]["function"]["arguments"]["data"]["ziel"], [202, 269])
        self.assertEqual(second["tool_calls"][0]["function"]["name"], "act")
        self.assertEqual(len(requests), 3)
        self.assertNotIn("tools", requests[1])
        self.assertIn("format", requests[1])
        self.assertNotIn("tools", requests[2])

    def test_menu_fields_are_not_passed_as_tool_arguments(self):
        agent = object.__new__(eko_ollama.Agent)
        agent.args = SimpleNamespace(rolle="unternehmer", model="local-test", ollama="http://127.0.0.1:11435",
                                     ctx=16384, name="Viktor")
        agent._opening_foundation = agent._opening_hall = agent._opening_home = agent._opening_freight = False
        agent._passive_streak = 0
        agent.urgency = 0
        with patch.object(eko_ollama.urllib.request, "urlopen", return_value=Response(
                {"message": {"content": '{"tool":"observe","arguments":{"felder":["voll"]}}'}})):
            result = agent.chat_json_tool([{"role": "user", "content": "Beobachte"}])
        self.assertEqual(result["tool_calls"][0]["function"]["arguments"], {})

    def test_double_wrapped_tool_call_is_unwrapped(self):
        # Partie 24.11.: {"tool":"act","arguments":{"tool":"act","arguments":{...}}} wurde als unvollstaendig verworfen
        agent = object.__new__(eko_ollama.Agent)
        agent.args = SimpleNamespace(rolle="unternehmer", model="local-test", ollama="http://127.0.0.1:11435",
                                     ctx=16384, name="Viktor")
        agent._opening_foundation = agent._opening_hall = agent._opening_home = agent._opening_freight = False
        agent._passive_streak = 0
        agent.urgency = 0
        agent.log = io.StringIO()
        with patch.object(eko_ollama.urllib.request, "urlopen", return_value=Response(
                {"message": {"content": '{"tool":"act","arguments":{"tool":"act","arguments":'
                                        '{"type":"LKW","data":{"ziel":[271,275]}}}}'}})):
            result = agent.chat_json_tool([{"role": "user", "content": "Fahr los"}])
        call = result["tool_calls"][0]["function"]
        self.assertEqual(call["name"], "act")
        self.assertEqual(call["arguments"], {"type": "LKW", "data": {"ziel": [271, 275]}})

    def test_act_with_only_wait_parameters_waits_even_when_wait_is_blocked(self):
        # Partie 24.11.: Greta (wait gesperrt) schickte act {bis: "einsatzbereit"} siebenmal, jedes Mal verworfen
        agent = object.__new__(eko_ollama.Agent)
        agent.args = SimpleNamespace(rolle="unternehmer", model="local-test", ollama="http://127.0.0.1:11435",
                                     ctx=16384, name="Greta")
        agent._opening_foundation = agent._opening_hall = agent._opening_home = agent._opening_freight = False
        agent._passive_streak = 3
        agent.urgency = 0
        agent.log = io.StringIO()
        with patch.object(eko_ollama.urllib.request, "urlopen", return_value=Response(
                {"message": {"content": '{"tool":"act","arguments":{"bis":"einsatzbereit"}}'}})):
            result = agent.chat_json_tool([{"role": "user", "content": "Mein LKW ist kaputt"}])
        call = result["tool_calls"][0]["function"]
        self.assertEqual(call["name"], "wait")
        self.assertEqual(call["arguments"], {"seconds": 20})

    def test_mayor_action_accepts_flat_model_parameters(self):
        agent = object.__new__(eko_ollama.Agent)
        agent.args = SimpleNamespace(rolle="buergermeister", model="local-test", ollama="http://127.0.0.1:11435",
                                     ctx=16384, name="Ingrid")
        agent._passive_streak = 0
        agent.urgency = 2
        agent.log = io.StringIO()
        with patch.object(eko_ollama.urllib.request, "urlopen", return_value=Response(
                {"message": {"content": '{"tool":"mayor_action","arguments":{"action":"stromtrasse_bauen",'
                                        '"option":"ST1","reason":"Wohnungen anschliessen"}}'}})):
            result = agent.chat_json_tool([{"role": "user", "content": "Versorge die Stadt"}])
        self.assertEqual(result["tool_calls"][0]["function"]["arguments"],
                         {"action": "stromtrasse_bauen", "params": {"option": "ST1", "reason": "Wohnungen anschliessen"}})

    def test_mayor_action_accepts_nested_aktion_from_local_model(self):
        agent = object.__new__(eko_ollama.Agent)
        agent.args = SimpleNamespace(rolle="buergermeister", model="local-test", ollama="http://127.0.0.1:11435",
                                     ctx=16384, name="Ingrid")
        agent._passive_streak = 0
        agent.urgency = 2
        agent.log = io.StringIO()
        with patch.object(eko_ollama.urllib.request, "urlopen", return_value=Response(
                {"message": {"content": '{"tool":"mayor_action","arguments":{"aktion":{'
                                        '"action":"versorgungsleitung_bauen","option":"wasser:4:5",'
                                        '"reason":"Wohnungen anschliessen"}}}'}})):
            result = agent.chat_json_tool([{"role": "user", "content": "Versorge die Stadt"}])
        self.assertEqual(result["tool_calls"][0]["function"]["arguments"],
                         {"action": "versorgungsleitung_bauen",
                          "params": {"option": "wasser:4:5", "reason": "Wohnungen anschliessen"}})

    def test_company_act_without_type_and_data_is_completed(self):
        # Partie 23.11.: Greta schickte {"aktion": {...}, "warum": ...} ohne type/data und wurde neunmal verworfen.
        agent = object.__new__(eko_ollama.Agent)
        agent.args = SimpleNamespace(rolle="unternehmer", model="local-test", ollama="http://127.0.0.1:11435",
                                     ctx=16384, name="Greta")
        agent._passive_streak = 0
        agent.urgency = 2
        agent.log = io.StringIO()
        with patch.object(eko_ollama.urllib.request, "urlopen", return_value=Response(
                {"message": {"content": '{"tool":"act","arguments":{"aktion":{"action":"collect_contracts"},'
                                        '"warum":"Auftraege einsammeln"}}'}})):
            result = agent.chat_json_tool([{"role": "user", "content": "Weiter"}])
        args = result["tool_calls"][0]["function"]["arguments"]
        self.assertEqual(args["type"], "Firma")
        self.assertEqual(args["data"]["aktion"], {"action": "collect_contracts"})

    def test_mayor_can_approve_procurement_outside_old_shortlist(self):
        agent = object.__new__(eko_ollama.Agent)
        agent.args = SimpleNamespace(rolle="buergermeister", model="local-test", ollama="http://127.0.0.1:11435",
                                     ctx=16384, name="Markus")
        agent._passive_streak = 0
        agent.urgency = 0
        agent.log = io.StringIO()
        sent = []
        agent.world = SimpleNamespace(act=lambda typ, data: sent.append((typ, data)) or {"ok": True},
                                      observe=lambda: {"ok": True, "mein_amt": {}})
        with patch.object(eko_ollama.urllib.request, "urlopen", return_value=Response(
                {"message": {"content": '{"tool":"mayor_action","arguments":{"action":"approve_procurement",'
                                        '"params":{"order_id":"B7","reason":"Baustoffe liefern"}}}'}})):
            chosen = agent.chat_json_tool([{"role": "user", "content": "Beschaffe Material"}])
        args = chosen["tool_calls"][0]["function"]["arguments"]
        self.assertTrue(agent.call_tool("mayor_action", args)["ok"])
        self.assertEqual(sent, [("Amt", {"aktion": {"action": "approve_procurement", "order_id": "B7",
                                                   "reason": "Baustoffe liefern"}})])

    def test_failed_procurement_shows_real_order_ids(self):
        agent = object.__new__(eko_ollama.Agent)
        agent.args = SimpleNamespace(rolle="buergermeister")
        agent._passive_streak = 0
        agent.world = SimpleNamespace(
            act=lambda _typ, _data: {"ok": False, "msg": "Vorschlag P13 ist nicht offen."},
            observe=lambda: {"ok": True, "mein_amt": {"stadtlager": {"vorschlaege": [
                {"id": "B6", "projekt": "P15"}, {"id": "B7", "projekt": "P15"}]}}})
        result = agent.call_tool("mayor_action", {"action": "approve_procurement",
                                                  "params": {"order_id": "P13", "reason": "Material"}})
        self.assertFalse(result["ok"])
        self.assertIn("B6, B7", result["msg"])

    def test_json_mode_survives_invalid_model_response(self):
        agent = object.__new__(eko_ollama.Agent)
        agent.args = SimpleNamespace(rolle="buergermeister", anbieter="ollama", model="local-test",
                                     ollama="http://127.0.0.1:11435", ctx=16384, think=False, name="Ingrid")
        agent._passive_streak = 0
        agent.urgency = 2
        agent.log = io.StringIO()
        agent._ollama_json_mode = True
        responses = iter([Response({"message": {"content": '{"tool":"mayor_action","arguments":{}}'}}),
                          Response({"message": {"content": '{"tool":"mayor_action","arguments":'
                                                           '{"action":"stromtrasse_bauen","option":"ST1"}}'}})])
        with patch.object(eko_ollama.urllib.request, "urlopen", side_effect=lambda *_args, **_kwargs: next(responses)):
            with self.assertRaises(eko_ollama.ModelGlitch):
                agent.chat([{"role": "user", "content": "Verbinde die Stadt"}])
            result = agent.chat([{"role": "user", "content": "Versuche es erneut"}])
        self.assertTrue(agent._ollama_json_mode)
        self.assertEqual(result["tool_calls"][0]["function"]["arguments"]["params"]["option"], "ST1")

    def test_repeated_observation_requires_next_step(self):
        agent = object.__new__(eko_ollama.Agent)
        agent.args = SimpleNamespace(rolle="unternehmer", model="local-test", ollama="http://127.0.0.1:11435",
                                     ctx=16384, name="Viktor")
        agent._opening_foundation = agent._opening_hall = agent._opening_home = agent._opening_freight = False
        agent._passive_streak = 0
        agent.urgency = 0
        agent._observe_streak = 2
        requests = []

        def urlopen(request, timeout):
            requests.append(json.loads(request.data))
            return Response({"message": {"content": '{"tool":"wait","arguments":{"seconds":10}}'}})

        with patch.object(eko_ollama.urllib.request, "urlopen", side_effect=urlopen):
            result = agent.chat_json_tool([{"role": "user", "content": "Lage ist bekannt"}])
        self.assertNotIn("observe", requests[0]["format"]["properties"]["tool"]["enum"])
        self.assertEqual(result["tool_calls"][0]["function"]["name"], "wait")

    def test_act_with_wait_arguments_uses_wait_instead_of_retrying(self):
        agent = object.__new__(eko_ollama.Agent)
        agent.args = SimpleNamespace(rolle="unternehmer", model="local-test", ollama="http://127.0.0.1:11435",
                                     ctx=16384, name="Greta")
        agent._opening_foundation = agent._opening_hall = agent._opening_home = agent._opening_freight = False
        agent._passive_streak = 0
        agent._nonworld_streak = 5
        agent.urgency = 0
        agent.world = SimpleNamespace(observe=lambda: {"ok": True, "du": {"unterwegs": True},
                                                      "meine_firma": {"transportchancen": []}})
        agent.log = io.StringIO()
        self.assertEqual([tool["name"] for tool in agent.available_tools()], ["wait"])
        with patch.object(eko_ollama.urllib.request, "urlopen", return_value=Response(
                {"message": {"content": '{"tool":"act","arguments":{"bis":"ankunft"}}'}})):
            result = agent.chat_json_tool([{"role": "user", "content": "Warte auf Ankunft"}])
        self.assertEqual(result["tool_calls"][0]["function"],
                         {"name": "wait", "arguments": {"bis": "ankunft"}})

    def test_act_without_type_uses_company_action_from_data(self):
        agent = object.__new__(eko_ollama.Agent)
        agent.args = SimpleNamespace(rolle="unternehmer", model="local-test", ollama="http://127.0.0.1:11435",
                                     ctx=16384, name="Viktor")
        agent._opening_foundation = agent._opening_hall = agent._opening_home = agent._opening_freight = False
        agent._passive_streak = 0
        agent.urgency = 0
        agent.log = io.StringIO()
        with patch.object(eko_ollama.urllib.request, "urlopen", return_value=Response(
                {"message": {"content": '{"tool":"act","arguments":{"data":{'
                                         '"aktion":{"action":"collect_contracts"}}}}'}})):
            result = agent.chat_json_tool([{"role": "user", "content": "Suche Auftraege"}])
        self.assertEqual(result["tool_calls"][0]["function"]["arguments"],
                         {"type": "Firma", "data": {"aktion": {"action": "collect_contracts"}}})


if __name__ == "__main__":
    unittest.main()
