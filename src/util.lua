-- Function to roll rdN.
-- ie : 3d6
-- returns sum (int), rolls (table)

function rdN(r, N)
	local rolls = {}
	local sum = 0
	
		for i = 1, r do
			result = math.random(1, N)
			table.insert(rolls, result)
			sum = sum + result
		end
	return sum, rolls
end