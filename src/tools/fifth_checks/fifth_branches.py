from fifth_validation import cart,init
step='''
if test_tick==140 then
 for mask=0,15 do
  run.pending=nil run.expired=empty()
  for gift=1,4 do run.picked[gift]=band(mask,shl(1,gift-1))!=0 end
  assert(ending_resolve()==(mask==15 and "Terra" or "Sol"),"gift mask ending")
 end
 for restored=1,4 do run.picked[restored]=true end
 for expired=1,4 do run.expired=empty() run.expired[expired]=true assert(ending_resolve()=="Sol","expired gift ending") end
 run.expired=empty() run.pending=4 run.picked[4]=nil
 assert(ending_resolve()=="Sol") assert(run.expired[4]) assert(not run.pending)
 printh("PASS ALL SIXTEEN GIFT MASKS AND FOUR EXPIRATIONS")
 dset(31,0) start_lab() brief_page=nil state="lab_invite" invite_page=3 choice=2 choice_ready=true interact_before=false
 test_keys[9]=true update_lab()
 assert(state=="lab_reject") assert(band(dget(31),16)!=0)
 draw_lab()
 printh("PASS INVITATION REJECTION AND ACHIEVEMENT") extcmd("shutdown")
end
'''
if __name__=='__main__':cart('branch-matrix',init,step,150,speed=2)
