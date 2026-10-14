function unpack_text(data)
 local parts=split(data,"~",false) data=parts[1]
 for i=2,#parts do
  local p=parts[i] local start=#data-tonum("0x"..sub(p,1,3))+1
  local count=tonum("0x"..sub(p,4,5)) local piece=sub(data,start)
  while count>0 do data..=sub(piece,1,min(count,#piece)) count-=#piece end
  data..=sub(p,6)
 end
 return data
end
function decode_frame(data,dest,size,delta)
 data=unpack_text(data) local pos=0
 if not delta then memset(dest,0,size) end
 for i=1,#data,2 do
  local byte=tonum("0x"..sub(data,i,i+1)) local count=flr(byte/16)+1 local c=byte%16
  for j=1,count do
   local addr=dest+flr(pos/2)
   poke(addr,bxor(peek(addr),shl(c,pos%2*4))) pos+=1
  end
 end
end
