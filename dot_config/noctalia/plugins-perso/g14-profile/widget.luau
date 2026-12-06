--!nonstrict
-- Vrai mode (pilote ASUS via /var/lib/g14-profile) + batterie.
-- Clic gauche : silencieux <-> performance ; clic droit : charge a 100 % une fois <-> 80 %.
local BAT = "/sys/class/power_supply/BAT1/"

local function num(name)
  return tonumber((noctalia.readFile(BAT .. name) or ""):match("%d+"))
end

local function duree(h)
  local m = math.floor(h * 60 + 0.5)
  return if m >= 60 then string.format("%d h %02d", m // 60, m % 60) else m .. " min"
end

-- lignes cle/valeur, rendues comme l'infobulle batterie de Noctalia
local function lignes(perf)
  local pct, now, full, cur, volt = num("capacity"), num("charge_now"), num("charge_full"), num("current_now"), num("voltage_now")
  local design = num("charge_full_design")
  local status = (noctalia.readFile(BAT .. "status") or "?"):gsub("%s+", "")
  local seuil = num("charge_control_end_threshold") or 100
  local rows = { { key = "Mode", value = if perf then "Performance" else "Silencieux" } }
  if pct then table.insert(rows, { key = "Battery", value = pct .. "%" }) end
  table.insert(rows, { key = "Status", value = status })
  if cur and cur > 0 and now and full then
    if status == "Discharging" then
      table.insert(rows, { key = "Time Left", value = duree(now / cur) })
    elseif status == "Charging" then
      local cible = full * seuil / 100
      if cible > now then table.insert(rows, { key = "Time to Full", value = duree((cible - now) / cur) }) end
    end
    if volt then table.insert(rows, { key = "Rate", value = string.format("%.1f W", cur * volt / 1e12) }) end
  end
  if full and design and design > 0 then
    table.insert(rows, { key = "Health", value = math.floor(full * 100 / design + 0.5) .. "%" })
  end
  table.insert(rows, { key = "Charge Limit", value = if seuil >= 100 then "100% (une fois)" else seuil .. "%" })
  return rows, pct
end

local function render()
  local perf = (noctalia.readFile("/var/lib/g14-profile") or ""):gsub("%s+", "") == "performance"
  local rows, pct = lignes(perf)
  barWidget.setGlyph(if perf then "flame" else "leaf")
  barWidget.setGlyphColor(if perf then "error" else "primary")
  barWidget.setText(if pct then pct .. "%" else "")
  barWidget.setTooltip(rows)
end

function update()
  noctalia.setUpdateInterval(3000) -- suit aussi Super+Shift+G
  render()
end

function onClick()
  noctalia.runAsync({ "sudo", "-n", "/usr/local/bin/g14-profile", "toggle" }, function() render() end)
end

-- asusctl repasse seul a 80 % apres une charge complete ponctuelle
function onRightClick()
  local seuil = num("charge_control_end_threshold") or 100
  local cmd = if seuil >= 100 then { "asusctl", "battery", "limit", "80" } else { "asusctl", "battery", "oneshot" }
  noctalia.runAsync(cmd, function() render() end)
end

render()
