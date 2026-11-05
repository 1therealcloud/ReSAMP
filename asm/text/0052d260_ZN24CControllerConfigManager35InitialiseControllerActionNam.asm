.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14AsciiToGxtCharPKcPc:near
extern _ZN9CMessages13GxtStringCopyEPcS0_t:near
extern aCamera_change_v:byte
extern aConversation_no:byte
extern aConversation_ye:byte
extern aGo_back:byte
extern aGo_forward:byte
extern aGo_left:byte
extern aGo_right:byte
extern aGroup_control_b:byte
extern aGroup_control_f:byte
extern aNetwork_talk:byte
extern aPed_1rst_pers_0:byte
extern aPed_1rst_pers_1:byte
extern aPed_1rst_pers_2:byte
extern aPed_1rst_person:byte
extern aPed_answer_phon:byte
extern aPed_center_came:byte
extern aPed_cycle_tar_0:byte
extern aPed_cycle_targe:byte
extern aPed_cycle_wea_0:byte
extern aPed_cycle_weapo:byte
extern aPed_duck:byte
extern aPed_fireweapon:byte
extern aPed_fireweapon_:byte
extern aPed_jumping:byte
extern aPed_lock_target:byte
extern aPed_lookbehind:byte
extern aPed_sniper_zo_0:byte
extern aPed_sniper_zoom:byte
extern aPed_sprint:byte
extern aShow_mouse_poin:byte
extern aSneak_about:byte
extern aSwitch_debug_ca:byte
extern aTake_screen_sho:byte
extern aToggle_dpad:byte
extern aToggle_submissi:byte
extern aVehicle_acceler:byte
extern aVehicle_brake:byte
extern aVehicle_enter_e:byte
extern aVehicle_firew_0:byte
extern aVehicle_firewea:byte
extern aVehicle_handbra:byte
extern aVehicle_horn:byte
extern aVehicle_lookbeh:byte
extern aVehicle_looklef:byte
extern aVehicle_lookrig:byte
extern aVehicle_mouselo:byte
extern aVehicle_radio_0:byte
extern aVehicle_radio_s:byte
extern aVehicle_steerdo:byte
extern aVehicle_steerle:byte
extern aVehicle_steerri:byte
extern aVehicle_steerup:byte
extern aVehicle_turretd:byte
extern aVehicle_turretl:byte
extern aVehicle_turretr:byte
extern aVehicle_turretu:byte
public _ZN24CControllerConfigManager35InitialiseControllerActionNameArrayEv
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager35InitialiseControllerActionNameArrayEv:
sub esp, 028h
push esi
push edi
lea eax, [esp + 8]
push eax
push offset aPed_lookbehind
mov esi, ecx
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea ecx, [esp + 014h]
push ecx
lea edx, [esi + 0454h]
push edx
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea eax, [esp + 01Ch]
push eax
push offset aPed_cycle_weapo
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea ecx, [esp + 028h]
push ecx
lea edx, [esi + 029Ch]
push edx
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea eax, [esp + 030h]
push eax
push offset aPed_cycle_wea_0
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea ecx, [esp + 03Ch]
push ecx
lea edx, [esi + 0274h]
push edx
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea eax, [esp + 044h]
push eax
push offset aPed_lock_target
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 044h
push 028h
lea ecx, [esp + 0Ch]
push ecx
lea edi, [esi + 092Ch]
push edi
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea edx, [esp + 014h]
push edx
push offset aPed_jumping
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea eax, [esp + 020h]
push eax
lea ecx, [esi + 0404h]
push ecx
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea edx, [esp + 028h]
push edx
push offset aPed_sprint
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea eax, [esp + 034h]
push eax
lea ecx, [esi + 042Ch]
push ecx
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea edx, [esp + 03Ch]
push edx
push offset aSneak_about
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea eax, [esp + 048h]
push eax
lea ecx, [esi + 04CCh]
push ecx
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
add esp, 048h
lea edx, [esp + 8]
push edx
push offset aPed_cycle_targe
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea eax, [esp + 014h]
push eax
lea ecx, [esi + 08B4h]
push ecx
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea edx, [esp + 01Ch]
push edx
push offset aPed_cycle_tar_0
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea eax, [esp + 028h]
push eax
lea ecx, [esi + 08DCh]
push ecx
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea edx, [esp + 030h]
push edx
push offset aPed_lock_target
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea eax, [esp + 03Ch]
push eax
push edi
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 044h]
push ecx
push offset aPed_center_came
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 044h
push 028h
lea edx, [esp + 0Ch]
push edx
lea eax, [esi + 0904h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 014h]
push ecx
push offset aVehicle_lookbeh
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 020h]
push edx
lea eax, [esi + 07C4h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 028h]
push ecx
push offset aPed_duck
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 034h]
push edx
lea eax, [esi + 047Ch]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 03Ch]
push ecx
push offset aPed_answer_phon
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 048h]
push edx
lea eax, [esi + 04A4h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
add esp, 048h
lea ecx, [esp + 8]
push ecx
push offset aVehicle_steerle
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 014h]
push edx
lea eax, [esi + 0544h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 01Ch]
push ecx
push offset aVehicle_steerri
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 028h]
push edx
lea eax, [esi + 056Ch]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 030h]
push ecx
push offset aVehicle_steerup
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 03Ch]
push edx
lea eax, [esi + 0594h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 044h]
push ecx
push offset aVehicle_steerdo
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 044h
push 028h
lea edx, [esp + 0Ch]
push edx
lea eax, [esi + 05BCh]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 014h]
push ecx
push offset aVehicle_looklef
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 020h]
push edx
lea eax, [esi + 0774h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 028h]
push ecx
push offset aVehicle_lookrig
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 034h]
push edx
lea eax, [esi + 079Ch]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 03Ch]
push ecx
push offset aVehicle_mouselo
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 048h]
push edx
lea eax, [esi + 07ECh]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
add esp, 048h
lea ecx, [esp + 8]
push ecx
push offset aVehicle_horn
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 014h]
push edx
lea eax, [esi + 06ACh]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 01Ch]
push ecx
push offset aVehicle_handbra
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 028h]
push edx
lea eax, [esi + 06FCh]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 030h]
push ecx
push offset aVehicle_acceler
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 03Ch]
push edx
lea eax, [esi + 05E4h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 044h]
push ecx
push offset aVehicle_brake
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 044h
push 028h
lea edx, [esp + 0Ch]
push edx
lea eax, [esi + 060Ch]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 014h]
push ecx
push offset aVehicle_radio_s
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 020h]
push edx
lea eax, [esi + 0634h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 028h]
push ecx
push offset aVehicle_radio_0
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 034h]
push edx
lea eax, [esi + 065Ch]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 03Ch]
push ecx
push offset aToggle_submissi
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 048h]
push edx
lea eax, [esi + 06D4h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
add esp, 048h
lea ecx, [esp + 8]
push ecx
push offset aPed_sniper_zoom
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 014h]
push edx
lea eax, [esi + 0364h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 01Ch]
push ecx
push offset aPed_sniper_zo_0
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 028h]
push edx
lea eax, [esi + 038Ch]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 030h]
push ecx
push offset aPed_1rst_person
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 03Ch]
push edx
lea eax, [esi + 0724h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 044h]
push ecx
push offset aPed_1rst_pers_0
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 044h
push 028h
lea edx, [esp + 0Ch]
push edx
lea eax, [esi + 074Ch]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 014h]
push ecx
push offset aPed_1rst_pers_1
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 020h]
push edx
lea eax, [esi + 0A1Ch]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 028h]
push ecx
push offset aPed_1rst_pers_2
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 034h]
push edx
lea eax, [esi + 0A44h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 03Ch]
push ecx
push offset aShow_mouse_poin
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 048h]
push edx
lea eax, [esi + 0B0Ch]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
add esp, 048h
lea ecx, [esp + 8]
push ecx
push offset aCamera_change_v
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 014h]
push edx
lea eax, [esi + 03DCh]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 01Ch]
push ecx
push offset aPed_fireweapon
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 028h]
push edx
lea eax, [esi + 0224h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 030h]
push ecx
push offset aPed_fireweapon_
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 03Ch]
push edx
lea eax, [esi + 024Ch]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 044h]
push ecx
push offset aVehicle_firewea
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 044h
push 028h
lea edx, [esp + 0Ch]
push edx
lea eax, [esi + 04F4h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 014h]
push ecx
push offset aVehicle_firew_0
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 020h]
push edx
lea eax, [esi + 051Ch]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 028h]
push ecx
push offset aVehicle_enter_e
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 034h]
push edx
lea eax, [esi + 03B4h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 03Ch]
push ecx
push offset aConversation_no
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 048h]
push edx
lea eax, [esi + 09A4h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
add esp, 048h
lea ecx, [esp + 8]
push ecx
push offset aConversation_ye
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 014h]
push edx
lea eax, [esi + 097Ch]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 01Ch]
push ecx
push offset aGroup_control_f
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 028h]
push edx
lea eax, [esi + 09CCh]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 030h]
push ecx
push offset aGroup_control_b
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 03Ch]
push edx
lea eax, [esi + 09F4h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 044h]
push ecx
push offset aGo_left
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 044h
push 028h
lea edx, [esp + 0Ch]
push edx
lea eax, [esi + 0314h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 014h]
push ecx
push offset aGo_right
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 020h]
push edx
lea eax, [esi + 033Ch]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 028h]
push ecx
push offset aGo_forward
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 034h]
push edx
lea eax, [esi + 02C4h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 03Ch]
push ecx
push offset aGo_back
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 048h]
push edx
lea eax, [esi + 02ECh]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
add esp, 048h
lea ecx, [esp + 8]
push ecx
push offset aVehicle_turretl
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 014h]
push edx
lea eax, [esi + 0814h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 01Ch]
push ecx
push offset aVehicle_turretr
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 028h]
push edx
lea eax, [esi + 083Ch]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 030h]
push ecx
push offset aVehicle_turretu
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 03Ch]
push edx
lea eax, [esi + 0864h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 044h]
push ecx
push offset aVehicle_turretd
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 044h
push 028h
lea edx, [esp + 0Ch]
push edx
lea eax, [esi + 088Ch]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 014h]
push ecx
push offset aNetwork_talk
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 020h]
push edx
lea eax, [esi + 0954h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 028h]
push ecx
push offset aToggle_dpad
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 034h]
push edx
lea eax, [esi + 0A94h]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 03Ch]
push ecx
push offset aSwitch_debug_ca
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 048h]
push edx
lea eax, [esi + 0ABCh]
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
add esp, 048h
lea ecx, [esp + 8]
push ecx
push offset aTake_screen_sho
call near ptr _Z14AsciiToGxtCharPKcPc
push 028h
lea edx, [esp + 014h]
push edx
add esi, 0AE4h
push esi
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
add esp, 014h
pop edi
pop esi
add esp, 028h
ret
db 090h,090h,090h,090h
.text ends
end
