map={}
count=1

for l in io.lines("data.txt") do
	map[count]={}
	for c=1, #l do
		map[count][c]=string.sub(l, c, c)=="#"
	end
	count=count+1
end

sum=0

for y=1, #map-1 do
	for x=1, #map[y]-1 do
		if map[y][x] then
			for s=1, math.min(#map-y, #map[y]-x) do
				if map[y+s][x+s] and map[y+s][x] and map[y][x+s] then sum=sum+1 end
			end
		end
	end
end

print("Resultado")
print("Parte 1 -", sum)

for y=1, #map-1 do
	for x=1, #map[y]-1 do
		for s=2, math.min(#map-y, #map[y]-x) do
			for pd=1, s-1 do
				if map[y][x+pd] and map[y+pd][x+s] and map[y+s-pd][x] and map[y+s][x+s-pd] then sum=sum+1 end
			end
		end
	end
end

print("Parte 2 -", sum)


