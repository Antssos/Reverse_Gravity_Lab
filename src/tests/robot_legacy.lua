robot_reference={
 "--------------------------------",
 "-------------999999999999999----",
 "------------9aaaaaaaaaaaaaaa9---",
 "------5555559a0000000000000a9---",
 "----555555559a0000000000000a9---",
 "---5555555559a00aa00000aa00a9---",
 "---5555555559a00aa00000aa00a9---",
 "---5555555559a00aa00000aa00a9---",
 "---5555555559a00aa00000aa00a9---",
 "---5555555559a0000000000000a9---",
 "----000555559aaaaaaaaaaaaaaa9---",
 "-------000009999999999999999----",
 "----------00044000--------------",
 "-----------004400---------------",
 "-----------004400---------------",
 "----------00000000--------------",
 "----4444444499999999999999------",
 "---444444449aaaaaaaaaaaaa94-----",
 "---440144449a900555500009a94----",
 "---440144449a900555500009a94----",
 "---440044449aaaaaaaaaaaaa94-----",
 "---444444449aaaaaaaaaaaaa94-----",
 "---444444449aaaaaaaaaaaaa94-----",
 "---000000009aa9aaaaaaaaaa94-----",
 "--0005555000999999999999990-----",
 "-005555555000000000000000550----",
 "-0550000555044440000000555550---",
 "00550055055055550000055500550---",
 "00550555055055550000055055050---",
 "-0550000555000000000055000550---",
 "-00555555500---------05555500---",
 "--000000000-----------000000----"
}
function robot_old()
 local p=player local pose=robot_pose()
 if abs(p.vx)>0.1 then facing_left=p.vx<0 end
 local phase=flr(p.tread)%3
 for y=1,32,2 do
  for x=1,32,2 do
   local pixel=sub(robot_reference[y],x,x)
   if pixel!="-" then
    local c=tonum("0x"..pixel)
    local dx=flr((x-1)/2) local dy=flr((y-1)/2)
    -- Moving teeth travel around the belt; hubs rotate with distance.
    if pose=="run" and dy>=12 then
     if dy==12 or dy==15 then
      if c==5 or c==6 then c=(dx+phase)%3==0 and 6 or 5 end
     elseif c==5 or c==6 then
      c=(dx+dy+phase)%3==0 and 6 or 5
     end
    end
    -- Art-only suspension and head tilt leave collision bounds intact.
    if dy<12 then
     if pose=="land" then dy=min(11,dy+1)
     elseif pose=="launch" then dy=max(0,dy-1)
     elseif pose=="rise" and dy<6 then dy=max(0,dy-1)
     elseif pose=="fall" and dy<6 then dy+=1 end
    elseif not p.grounded then
     -- Tuck the offset tracks inward during flight.
     if dx<6 then dx+=1 elseif dx>10 then dx-=1 end
    end
    pset(flr(p.x)+(facing_left and 15-dx or dx),flr(p.y)+dy,c)
   end
  end
 end
end

