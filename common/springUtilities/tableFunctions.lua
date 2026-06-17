local function customKeyToUsefulTable(dataRaw)
	if not dataRaw then
		return
	end
	-- REVIEW NOTE: Introduced by 61d5899f45f (2022-08-17 14:34:54 +0200, PR #1153).
	-- Issue: `not type(dataRaw) == 'string'` is always false for non-nil values, so bad modoption data could reach string.gsub and error.
	-- Fix: Compare the type result directly and keep the intended diagnostic branch.
	if type(dataRaw) ~= 'string' then
		Spring.Echo("Customkey data error! type == " .. type(dataRaw))
	else
		dataRaw = string.gsub(dataRaw, '_', '=')
		dataRaw = string.base64Decode(dataRaw)
		local dataFunc, err = loadstring("return " .. dataRaw)
		if dataFunc then
			local success, usefulTable = pcall(dataFunc)
			if success then
				return usefulTable
			end
		end
		if err then
			Spring.Echo("Customkey error", err)
		end
	end
end

return {
	CustomKeyToUsefulTable = customKeyToUsefulTable,
}
