.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CGangWars11ProvocationE:byte
extern _ZN9CGangWars18TimeTillNextAttackE:byte
extern _ZN9CGangWars23ReleaseCarsInAttackWaveEv:near
extern _ZN9CGangWars23ReleasePedsInAttackWaveEbb:near
extern _ZN9CGangWars28MakeEnemyGainInfluenceInZoneEii:near
extern _ZN9CGangWars5Gang1E:byte
extern _ZN9CGangWars5StateE:byte
extern _ZN9CGangWars6State2E:byte
extern _ZN9CTheZones24FillZonesWithGangColoursEb:near
extern __ftol2:near
extern _rand:near
extern unk_858c20:byte
extern unk_858c54:byte
extern unk_858c7c:byte
extern unk_8598b4:byte
extern unk_8598b8:byte
public _ZN9CGangWars10EndGangWarEb
public loc_44651a
public loc_44653c
.text segment byte public use32 'CODE'
_ZN9CGangWars10EndGangWarEb:
push ecx
mov eax, dword ptr ds:[_ZN9CGangWars6State2E]
test eax, eax
mov dword ptr ds:[_ZN9CGangWars5StateE], 0
je short loc_44653c
mov dword ptr ds:[_ZN9CGangWars6State2E], 0
call near ptr _rand
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858c20]
fmul dword ptr ds:[unk_8598b8]
fadd dword ptr ds:[unk_8598b4]
call near ptr __ftol2
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_44651a
fadd dword ptr ds:[unk_858c54]
loc_44651a:
push 0
fstp dword ptr ds:[_ZN9CGangWars18TimeTillNextAttackE]
push 1
call near ptr _ZN9CGangWars23ReleasePedsInAttackWaveEbb
mov ecx, dword ptr ds:[_ZN9CGangWars5Gang1E]
lea eax, [eax + eax*2]
push eax
push ecx
call near ptr _ZN9CGangWars28MakeEnemyGainInfluenceInZoneEii
add esp, 010h
loc_44653c:
push 0
mov dword ptr ds:[_ZN9CGangWars11ProvocationE], 0
call near ptr _ZN9CTheZones24FillZonesWithGangColoursEb
mov edx, dword ptr [esp + 0Ch]
push edx
push 1
call near ptr _ZN9CGangWars23ReleasePedsInAttackWaveEbb
add esp, 010h
jmp near ptr _ZN9CGangWars23ReleaseCarsInAttackWaveEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
