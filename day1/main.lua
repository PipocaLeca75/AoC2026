amount={}
counts={}
amountAndNumber={}

for l in io.lines("data.txt") do
	amount[l]=1+(amount[l] or 0)
end

for n, a in pairs(amount) do
	if not counts[a] then counts[a]={} end
	table.insert(counts[a], n)
end

for a, ns in pairs(counts) do
	table.insert(amountAndNumber, {a, ns})
end

table.sort(amountAndNumber, function(a, b)
	return b[1] <= a[1]
end)

f={}
for _, t in pairs(amountAndNumber) do
	for _, v in pairs(t[2]) do
		table.insert(f, v)
	end
end

maxProduct=f[1]*f[2]*f[3]
minProduct=f[#f]*f[#f-1]*f[#f-2]

print("Respostas")
print("Parte 1 -", maxProduct)
print("Parte 2 -", minProduct)