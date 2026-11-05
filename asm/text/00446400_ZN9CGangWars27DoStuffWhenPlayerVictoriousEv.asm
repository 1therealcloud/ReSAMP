.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN5CText3GetEPKc:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN9CGangWars11ProvocationE:byte
extern _ZN9CGangWars12CheerVictoryEv:near
extern _ZN9CGangWars17TellGangMembersToEi:near
extern _ZN9CGangWars18TimeTillNextAttackE:byte
extern _ZN9CGangWars23ReleaseCarsInAttackWaveEv:near
extern _ZN9CGangWars23ReleasePedsInAttackWaveEbb:near
extern _ZN9CGangWars5StateE:byte
extern _ZN9CMessages10AddMessageEPKcPtjtb:near
extern _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_:near
extern _ZN9CTheZones24FillZonesWithGangColoursEb:near
extern aGw_yrs:byte
extern unk_8598fc:byte
extern unk_859928:byte
public _ZN9CGangWars27DoStuffWhenPlayerVictoriousEv
public loc_4464ab
.text segment byte public use32 'CODE'
_ZN9CGangWars27DoStuffWhenPlayerVictoriousEv:
push 0
push 1
call near ptr _ZN9CGangWars23ReleasePedsInAttackWaveEbb
add esp, 8
call near ptr _ZN9CGangWars23ReleaseCarsInAttackWaveEv
call near ptr _ZN9CGangWars12CheerVictoryEv
push 1
push 1
push 01194h
push offset aGw_yrs
mov ecx, offset TheText
mov dword ptr ds:[_ZN9CGangWars5StateE], 0
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
push 0
push -1
push -1
push -1
push -1
push -1
push -1
push offset aGw_yrs
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
push 1
mov dword ptr ds:[_ZN9CGangWars11ProvocationE], 0
call near ptr _ZN9CGangWars17TellGangMembersToEi
push 042340000h
push 044h
call near ptr _ZN6CStats13IncrementStatEtf
push 0
call near ptr _ZN9CTheZones24FillZonesWithGangColoursEb
fld dword ptr ds:[_ZN9CGangWars18TimeTillNextAttackE]
fsub dword ptr ds:[unk_8598fc]
add esp, 030h
fcom dword ptr ds:[unk_859928]
fnstsw ax
test ah, 041h
jne short loc_4464ab
fstp dword ptr ds:[_ZN9CGangWars18TimeTillNextAttackE]
ret
loc_4464ab:
fstp st(0)
mov dword ptr ds:[_ZN9CGangWars18TimeTillNextAttackE], 046EA6000h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
