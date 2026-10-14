-- Fifth-level adapters use the 1014 run fields and shared collection rules.
function fifth_distance(dx,dy)
 return sqrt((dx/4)^2+(dy/4)^2)*4
end
function fifth_solids()
 return lab_solids()
end

function fifth_support()
 for b in all(fifth_solids()) do
  if player.x<b.x+b.w and player.x+player.w>b.x and
   (abs(player.y+player.h-b.y)<0.2 or abs(player.y-b.y-b.h)<0.2) then return b end
 end
end

function fifth_deploy(edge)
 if deployed then
  local valid=false
  for b in all(fifth_solids()) do if b==deployed then valid=true end end
  if edge or not valid then deployed=nil return end
 elseif edge and run.deploy and player.grounded then
  deployed=fifth_support()
  if deployed then deploy_x=player.x-deployed.x deploy_y=player.y-deployed.y end
 end
end

function deployed_move()
 jump_before=stat(28,44)
 player.x=deployed.x+deploy_x player.y=deployed.y+deploy_y
 player.vx=0 player.vy=0 player.grounded=true
end

function fifth_flip()
 if flip_cooldown>0 then return false end
 gravity=-gravity flip_cooldown=30
 if not deployed then player.grounded=false end
 for b in all(bombs) do b.counter=true end
 sfx(18,3) return true
end

-- Resolve the same four substeps and reflect in the surface's reference frame.
function fifth_cells()
 local solids=fifth_solids()
 for b in all(batteries) do
  b.life=(b.life or 240)-1
  if not run.bounce and b.life<=0 then burst(b) del(batteries,b)
  else
   for step=1,4 do
    local ox,oy=b.x,b.y local hit=false
    b.x+=b.vx/4
    for s in all(solids) do
     if overlap(b,s) then
      if ox+b.w<=s.x+0.01 then b.x=s.x-b.w
      elseif ox>=s.x+s.w-0.01 then b.x=s.x+s.w
      else b.x=ox+b.w/2<s.x+s.w/2 and s.x-b.w or s.x+s.w end
      if run.bounce then b.vx=2*(s.x-(s.previous_x or s.x))-b.vx else hit=true end
      break
     end
    end
    integrate_y(b,level.battery_g*gravity,0.25)
    for s in all(solids) do
     if overlap(b,s) then
      if oy+b.h<=max(s.y,s.previous_y or s.y)+0.01 then b.y=s.y-b.h
      elseif oy>=min(s.y,s.previous_y or s.y)+s.h-0.01 then b.y=s.y+s.h
      else b.y=oy+b.h/2<s.y+s.h/2 and s.y-b.h or s.y+s.h end
      if run.bounce then b.vy=2*(s.y-(s.previous_y or s.y))-b.vy else hit=true end
      break
     end
    end
    if b.x<8 or b.x+b.w>184 then
     b.x=mid(8,b.x,184-b.w) if run.bounce then b.vx=-b.vx else hit=true end
    end
    if b.y<0 or b.y+b.h>lab.height then
     b.y=mid(0,b.y,lab.height-b.h) if run.bounce then b.vy=-b.vy else hit=true end
    end
    for h in all(lab.pits) do if overlap(b,crusher_box(h)) then hit=true end end
    for bomb in all(bombs) do if overlap(b,bomb) then hit=true end end
    if collect_cell(player,b) then break end
    if hit then burst(b) del(batteries,b) break end
   end
  end
 end
end

function fifth_reward_update(e,a,d,f)
 if not reward_open then
  if not e or run.pending!=4 then return false end
  reward_open=true reward_choice=nil reward_ready=false
  return true
 end
 if not a and not d then reward_ready=true end
 if reward_ready and a!=d then reward_choice=a and 1 or 2 end
 if f and reward_choice then
  run.picked[4]=reward_choice run.pending=nil reward_open=false
  if reward_choice==1 then
   run.half[5]=true
   local damage=boss.max_hp-boss.hp
   boss.max_hp=fifth_config.hp/2 boss.hp=max(0,boss.max_hp-damage)
   if boss.hp==0 then fifth_victory() end
  else
   run.collect=true collector={x=player.x,y=player.y,w=6,h=6}
  end
 end
 return true
end

function fifth_feed()
 if gravity>=0 or not player.grounded or not touch(player,lab.pod) or charge<=0 then return 0 end
 local n=min(charge,fifth_config.tank-turret.energy)
 if n<=0 then return 0 end
 turret.energy+=n charge-=n sfx(23,3)
 return n
end
