sum=0

for l in io.lines("data.txt") do
	vls={}
	count=0
	for i=1, #l do
		if not vls[string.sub(l, i, i)] then
			vls[string.sub(l, i, i)]=true
			count=count+1
		end
	end
	if (count==1) or ((count==2) and (vls["?"])) then
		sum=sum+1
	else
		for i=count-1, #l do
			for j=1, i do
				lastsignificant="?"
				for t=j, #l, i do
					c=(string.sub(l, t, t)=="") and ("?") or (string.sub(l, t, t))
					if c~="?" then
						if lastsignificant=="?" then lastsignificant=c else
							if lastsignificant~=c then
								goto b
							end
						end
					end
				end
			end
			sum=sum+i
			break
			::b::
		end
	end
end

print("Respostas")
print("Parte 1 -", sum)

l=string.gsub(io.open("data.txt"):read("*a"), "\n", "")
sum=0
vls={}
	count=0
	for i=1, #l do
		if not vls[string.sub(l, i, i)] then
			vls[string.sub(l, i, i)]=true
			count=count+1
		end
	end
	if (count==1) or ((count==2) and (vls["?"])) then
		sum=sum+1
	else
		for i=count-1, #l do
			for j=1, i do
				lastsignificant="?"
				for t=j, #l, i do
					c=(string.sub(l, t, t)=="") and ("?") or (string.sub(l, t, t))
					if c~="?" then
						if lastsignificant=="?" then lastsignificant=c else
							if lastsignificant~=c then
								goto b
							end
						end
					end
				end
			end
			sum=sum+i
			break
			::b::
		end
	end
print("Parte 2 -", sum)