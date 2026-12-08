local display = assert(os.getenv("TTEST_FIRMWARE_SCREEN"), "TTEST_FIRMWARE_SCREEN is not set")
local rows, cols, every = 24, 80, 6

local function own_pid()
  local stream = assert(io.open("/proc/self/stat", "rb"))
  local pid = tonumber(stream:read("a"):match("^(%d+) "))
  stream:close()
  return assert(pid)
end

local function publish(name, data)
  local path = display .. "/" .. name
  local partial = path .. ".partial"
  local stream = assert(io.open(partial, "wb"))
  stream:write(data)
  stream:close()
  assert(os.rename(partial, path))
end

local screen
for _, device in pairs(manager.machine.screens) do
  assert(screen == nil, "the firmware route expects exactly one emulated screen")
  screen = device
end
assert(screen, "the firmware route expects exactly one emulated screen")

local pid, frame, last, announced = own_pid(), 0, nil, false
local served

local function requested_frame()
  local stream = io.open(display .. "/capture.request", "rb")
  if stream then
    local nonce = stream:read(33)
    stream:close()
    if nonce and #nonce == 32 and nonce:match("^[0-9a-f]+$") and nonce ~= served then
      return nonce
    end
  end
end

local function capture()
  frame = frame + 1
  if frame % every ~= 0 then
    return
  end
  local nonce = requested_frame()
  local pixels, width, height = screen:pixels()
  width, height = width or screen.width, height or screen.height
  if not (width and height and width % cols == 0 and height % rows == 0 and #pixels == width * height * 4) then
    return
  end
  if nonce then
    publish(string.format("capture-%d-%s.ppm", pid, nonce),
            string.format("P6\n%d %d\n255\n", width, height) .. (pixels:gsub("(.)(.)(.)(.)", "%3%2%1")))
    served = nonce
  end
  if pixels == last then
    return
  end
  last = pixels
  publish("firmware.pgm", string.format("P5\n%d %d\n255\n", width, height) .. (pixels:gsub("(.)(.)(.)(.)", "%2")))
  if not announced then
    announced = true
    publish("firmware.window", string.format(
      '{"pid": %d, "raster": "firmware.pgm", "width": %d, "height": %d, "text": [0, 0, %d, %d]}',
      pid, width, height, width // cols, height // rows))
  end
end

firmware_screen_subscription = emu.add_machine_frame_notifier(capture)
