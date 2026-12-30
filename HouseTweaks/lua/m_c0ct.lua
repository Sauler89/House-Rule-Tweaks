-- Cleric/Thieves: the special abilities button switches button 4 between Thieving and Turn Undead.
-- Action bar 15 = cleric/thief, 106 = special abilities; class 15 = cleric/thief; modal state 4 = turning undead.
C0_ClericThiefTurnUndeadButton = 0
function C0_ClericThiefSwitchButtons(config, state)
   if state ~= 15 and state ~= 106 then
      return
   end

   if state == 15 then
      EEex_Actionbar_SetButton(4, EEex_Actionbar_ButtonType.THIEVING)
   end

   local selected = EEex_GameObject_GetSelected()
   if selected == nil or selected:getClass() ~= 15 then
      return
   end

   -- first press: go back to the main bar, now with Turn Undead
   if state == 106 and C0_ClericThiefTurnUndeadButton == 0 then
      C0_ClericThiefTurnUndeadButton = 1
      EEex_Actionbar_SetState(15)
   end
   if state == 15 and (C0_ClericThiefTurnUndeadButton == 1 or selected:getModalState() == 4) then
      EEex_Actionbar_SetButton(4, EEex_Actionbar_ButtonType.TURN_UNDEAD)
   end
   -- the next press opens the special abilities, the next main bar starts over
   if state == 106 and C0_ClericThiefTurnUndeadButton == 1 then
      C0_ClericThiefTurnUndeadButton = 2
   end
   if state == 15 and C0_ClericThiefTurnUndeadButton == 2 then
      C0_ClericThiefTurnUndeadButton = 0
   end
end
EEex_Actionbar_AddListener(C0_ClericThiefSwitchButtons)
