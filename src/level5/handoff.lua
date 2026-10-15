-- Portable fourth-to-fifth checkpoint for separate PICO-8 cartridges.
fifth_handoff_id="reverse_gravity_lab_level5_v1"
fifth_seen_names={"intro","delivery","gifts","accident","lab","bridge","fifth_intro","fifth_rescue"}
function fifth_store_open()
 if not fifth_store_ready then cartdata(fifth_handoff_id) fifth_store_ready=true end
end

function fifth_flags(tab,n)
 local bits=0
 for i=1,n do if tab and tab[i] then bits=bor(bits,shl(1,i-1)) end end
 return bits
end
function fifth_unpack_flags(bits,n)
 local tab={}
 for i=1,n do if band(bits,shl(1,i-1))!=0 then tab[i]=true end end
 return tab
end

function fifth_checkpoint_write(entry)
 local r=entry.run
 if not r or not r.done or not r.done[4] then return false end
 fifth_store_open()
 dset(0,0) dset(1,1)
 dset(2,r.capacity or 25) dset(3,mid(0,entry.charge or 0,r.capacity or 25))
 dset(4,entry.gravity or 1)
 dset(5,r.bounce and 1 or 0) dset(6,r.deploy and 1 or 0) dset(7,r.collect and 1 or 0)
 dset(8,fifth_flags(r.done,5)) dset(9,fifth_flags(r.expired,4)) dset(10,fifth_flags(r.half,5))
 for i=1,4 do dset(10+i,r.picked and r.picked[i] or 0) end
 local seen=0
 for i=1,#fifth_seen_names do
  if r.seen and r.seen[fifth_seen_names[i]] then seen=bor(seen,shl(1,i-1)) end
 end
 dset(15,seen) dset(16,fifth_flags(r.seen,16))
 dset(0,5150) return true
end

function fifth_checkpoint_read()
 fifth_store_open()
 if dget(0)!=5150 or dget(1)!=1 then return end
 local capacity=dget(2) local direction=dget(4)
 if capacity!=25 and capacity!=50 or direction!=1 and direction!=-1 then return end
 local r={capacity=capacity,bounce=dget(5)==1,deploy=dget(6)==1,collect=dget(7)==1,
  done=fifth_unpack_flags(dget(8),5),expired=fifth_unpack_flags(dget(9),4),
  half=fifth_unpack_flags(dget(10),5),picked={},seen=fifth_unpack_flags(dget(16),16)}
 for i=1,4 do if dget(10+i)>0 then r.picked[i]=dget(10+i) end end
 for i=1,#fifth_seen_names do
  if band(dget(15),shl(1,i-1))!=0 then r.seen[fifth_seen_names[i]]=true end
 end
 dset(0,0)
 return {run=r,charge=mid(0,dget(3),capacity),gravity=direction}
end

function fifth_handoff(entry,cart_path)
 if not fifth_checkpoint_write(entry) then return false end
 load(cart_path,"","handoff") return true
end
