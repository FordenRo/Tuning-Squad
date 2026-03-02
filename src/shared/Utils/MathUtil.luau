local MathUtil = {}

--- Return `n` rounded to `ndigits` precision after the decimal point.
function MathUtil.Round(n: number, ndigits: number?): number
	local decimalPivot = 10 ^ (ndigits or 0)
	return math.round(n * decimalPivot) / decimalPivot
end

return table.freeze(MathUtil)
