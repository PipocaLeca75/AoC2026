function oct(n)
	r=""
	m=n%8
	q, _=math.modf(n/8)
	while (q~=0) or (m~=0) do
		r=tostring(m) .. r
		m=q%8
		q, _=math.modf(q/8)
	end
	return tonumber(r)
end

function opnum(n, op)
	if op=="[bksp]" then
		return (#tostring(n)>1) and (tonumber(string.sub(tostring(n), 1, -2))) or 0
	elseif op=="[oct]" then
		if n==0 then return 0 end
		return oct(n)
	elseif string.sub(op, 2, 2)=="/" then
		return math.floor(n/tonumber(string.sub(op, 3, 3)))
	elseif string.sub(op, 2, 2)=="*" then
		return n*tonumber(string.sub(op, 3, 3))
	elseif string.match(op, "%[[0-9]%-%>[0-9]%]") then
		f, t = string.match(op, "%[([0-9])%-%>([0-9])%]")
		h, _=string.gsub(tostring(n), tostring(f), tostring(t))
		return tonumber(h)
	elseif string.match(op, "%[[0-9]%]") then
		return (n==0) and tonumber(string.match(op, "%[([0-9])%]")) or tonumber(tostring(n) .. string.match(op, "%[([0-9])%]"))
	end
end

possibleNumbers={}
operations={}

function i(start)
	y={}
	for n, _ in pairs(start) do
		for op=1, #operations do
			a=opnum(n, operations[op])
			possibleNumbers[a]=true
			y[a]=true
		end
	end
	return y
end

for op in string.gmatch(io.open("data.txt"):read("*a"), "([%[%]%-%>%/%*%l%d]*)%s*") do
	table.insert(operations, op)
	print(op)
end

tb={[0]=true}

for j=1, 3 do
	tb=i(tb)
end

sum=0

for a, _ in pairs(possibleNumbers) do
	sum=sum+a
end

print("Respostas")
print("Parte 1 -", sum)

possibleNumbers={}

function k(start)
	w={}
	for n, _ in pairs(start) do
		for op=1, #operations do
			a=opnum(n, operations[op])
			if #tostring(a)<=4 then
				possibleNumbers[a]=true
				w[a]=true
			end
		end
	end
	return w
end

tb={[0]=true}

for j=1, 2*#operations do
	tb=k(tb)
end

sum=0

for a, _ in pairs(possibleNumbers) do
	sum=sum+a
end

print("Parte 2 -", sum)
