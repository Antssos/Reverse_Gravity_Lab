function init_reverse() end
function cache_titles() end
function update_drone() end
function update_accident() accident_age+=1 end
function render_lab_briefing() end
function update_lab_briefing() end
function _init()
 local realstat=stat local keys={} local confirm=false
 local music_calls=0 local last_sound=nil
 music=function() music_calls+=1 end
 sfx=function(n) last_sound=n end
 btnp=function(n) return confirm and n==5 end
 stat=function(n,k) if n==28 then return keys[k] or false end return realstat(n,k) end
 -- P also works while the first-level introduction is open.
 start_round() assert(tutorial=="intro")
 keys={[19]=true} _update()
 assert(state=="accident" and accident_age==0 and deposited==100 and charge==0)
 assert(tutorial==nil and dialog==5 and dialog_line==1 and #dialog_queue==0)
 local calls=music_calls
 _update() _update()
 assert(accident_age==2 and music_calls==calls,"held P must not rewind the animation")
 -- A mid-jump/pit shortcut arrives at the recycler, not inside a hazard.
 keys={} start_round() tutorial=nil deposited=40 charge=12
 player.x=44 player.y=124 player.grounded=false player.falling_pit=true
 keys={[19]=true} _update()
 assert(accident_age==0 and deposited==100 and charge==0)
 assert(player.x==92 and player.y==100 and player.grounded and not player.falling_pit)
 -- Holding P across the level transition must not skip the next level.
 start_lab() _update()
 assert(state=="lab" and deposited==0 and brief_page==1)
 keys={} _update() calls=music_calls
 keys={[19]=true} _update()
 assert(state=="lab_clear" and deposited==100 and charge==0 and brief_page==nil)
 assert(lab_time==0 and last_sound==23 and music_calls==calls)
 _update() assert(state=="lab_clear","P stops at completion, before X continuation")
 confirm=true _update() confirm=false assert(state=="third")
 -- Same completion boundary during active second-level gameplay.
 keys={} start_lab() brief_page=nil deposited=38 charge=13 lab_time=456
 keys={[19]=true} _update()
 assert(state=="lab_clear" and deposited==100 and charge==0 and lab_time==456)
 printh("PASS: P skips both levels to completion entry, bypasses introductions, preserves music, and never repeats across held keys")
 extcmd("shutdown")
end
