from fifth_validation import cart,init
step='''
test_keys[9]=false test_keys[19]=false test_keys[4]=false
if fifth_story or scene and scene.page then test_keys[9]=test_tick%8==0 end
if test_tick==140 then
 for value in all(split("0.5,1,2,4,10")) do
  dset(30,value)
  fifth_phase_begin(1) assert(boss.max_hp==100*value)
  fifth_phase_begin(2) assert(boss.max_hp==100*value)
  fifth_phase_begin(3) assert(boss.max_hp==999)
 end
 dset(30,1) fifth_entry.phase=1 fifth_reset()
 printh("PASS FIVE BOSS MULTIPLIERS")
end
if test_tick==280 then
 assert(not scene)
 test_ram_a=menu_bytes(0x8000) test_ram_b=menu_bytes(0xa000) test_ram_audio=menu_bytes(0x3100)
end
if test_tick==282 then test_keys[19]=true end
if test_tick==284 then assert(main_menu==1) printh("PASS P MENU") end
if test_tick==286 then test_keys[4]=true end
if test_tick==288 or test_tick==290 then test_keys[9]=true end
if test_tick==294 then
 assert(not main_menu,"menu closed") assert(stage==5,"stage restored") assert(boss.phase==1,"phase restored")
 assert(test_ram_a==menu_bytes(0x8000),"RAM 8000") assert(test_ram_b==menu_bytes(0xa000),"RAM a000") assert(test_ram_audio==menu_bytes(0x3100),"audio RAM")
 printh("PASS MENU RESTORES FIFTH CACHES AND AUDIO") extcmd("shutdown")
end
'''
if __name__=='__main__':cart('settings-menu',init,step,300,speed=2,strip=('robot_turn',))
