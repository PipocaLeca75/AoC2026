list={
	["r"]=1,
	["o"]=2,
	["y"]=3,
	["g"]=4,
	["b"]=5,
	["v"]=6
}
count={
	["r"]=0,
	["o"]=0,
	["y"]=0,
	["g"]=0,
	["b"]=0,
	["v"]=0
}
pos=1
sum=0

i=io.open("data.txt"):read("*a")

for a in string.gmatch(i, "([roygbv])") do
	count[a]=count[a]+1
end

for a in string.gmatch(i, "([roygbv])") do
	p=list[a]
	sum=sum+((p<=pos and (6-pos+p)) or (p-pos))
	pos=p
end

print("Respostas")
print("Parte 1 -", sum)

pos=1
sum=count["r"]*6
order={"v", "b", "g", "y", "o"}
for j=1, 5 do
	a=order[j]
	sum=sum+(math.max(0, count[a]-1)*6)
	if count[a] > 0 then
		sum=sum+(list[a]<=pos and (6-pos+list[a]) or (list[a]-pos))
		pos=list[a]
	end
end

print("Parte 2 -", sum)