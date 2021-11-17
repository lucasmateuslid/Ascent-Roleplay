cameraPosition = {
	{1204.375, -488.3369140625, 193.68672180176, 1254.0888671875, -709.73828125, 168.93957519531, 902.78125, -2046.1171875, 126.89632415771, 1326.005859375, -1506.82421875, 90.99028778076,40000},
	{2934.8251953125, -1903.3349609375, 63.389129638672, 2672.46484375, -1706.90234375, 71.158432006836, 2159.9765625, -1890.1640625, 52.366584777832, 1615.2890625, -2203.3125, 39.027252197266, 40000},
	{2019.3046875, -1851.3701171875, 8.8369693756104, 2039.3046875, -1851.3701171875, 8.8369693756104, 2496.412109375, -1851.8974609375, 3.7407033443451, 2516.412109375, -1851.8974609375, 3.7407033443451, 40000},
	{1479.1708984375, -907.7998046875, 157.27688598633, 1308.4365234375, -787.44921875, 101.86915588379, 153.45703125, -1725.8759765625, 200.7652130127, 530.95703125, -1193.9462890625, 69.442398071289, 40000},
	{878.455078125, -1545.142578125, 79.936729431152, 725.533203125, -1481.2529296875, 10.100814819336, 435.046875, -1927.6533203125, 56.113700866699, 722.794921875, -1934.84375, 5.0585250854492, 40000},
	{1564.96875, -1305.927734375, 400.03671264648, 1493.982421875, -1691.9453125, 26.627010345459, 1233.90234375, -1488.73828125, 140.12214660645, 898.9267578125, -1710.4404296875, 25.806222915649, 40000}
}

activeCamera = -1
cameraTick = 0

function renderCamera()
	local renderCameraTick = getTickCount()
	local cameraProgress = renderCameraTick - cameraTick
	if (cameraProgress/cameraPosition[activeCamera][13] < 1) then
		local cX, cY, cZ = interpolateBetween ( 
				cameraPosition[activeCamera][1], cameraPosition[activeCamera][2], cameraPosition[activeCamera][3],
				cameraPosition[activeCamera][4], cameraPosition[activeCamera][5], cameraPosition[activeCamera][6],
				cameraProgress/cameraPosition[activeCamera][13], "Linear"
			)
			
		local rX, rY, rZ = interpolateBetween ( 
				cameraPosition[activeCamera][7], cameraPosition[activeCamera][8], cameraPosition[activeCamera][9],
				cameraPosition[activeCamera][10], cameraPosition[activeCamera][11], cameraPosition[activeCamera][12],
				cameraProgress/cameraPosition[activeCamera][13], "Linear"
			)
		setCameraMatrix(cX, cY, cZ, rX, rY, rZ)
	elseif (cameraProgress/cameraPosition[activeCamera][13] >= 1) then
		activeCamera = activeCamera + 1
		if (activeCamera > #cameraPosition) then
			activeCamera = 1
		end
		cameraTick = getTickCount()
	end
end