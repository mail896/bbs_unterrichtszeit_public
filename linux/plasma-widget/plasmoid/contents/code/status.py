import json
import sys
from datetime import datetime
from pathlib import Path

app = Path("/usr/share/unterrichtszeit")
sys.path.insert(0, str(app))
from school import BERLIN, SchoolClock

now = datetime.now(BERLIN)
state = SchoolClock(app / "assets/calendar.json").evaluate(now)
slot = state["slot"]
remaining = state["remaining"]
print(json.dumps(dict(isOff=not slot and remaining is None and state["status"] != "Feierabend", status=state["status"], span=slot.span if slot else "",
                      deadline=int(now.timestamp()) + remaining if remaining is not None else 0,
                      label=state["label"], note=state["note"], calendar=state["calendar"])))
