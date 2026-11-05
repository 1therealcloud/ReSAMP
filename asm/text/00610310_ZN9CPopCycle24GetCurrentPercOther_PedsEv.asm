.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN11CTheScripts18IsPlayerOnAMissionEv:near
extern _ZN7CDarkel13FrenzyOnGoingEv:near
extern _ZN8CWeather4RainE:byte
extern __ftol2:near
extern currentPopcycleGroup:byte
extern fOne:byte
extern unk_858c98:byte
extern unk_c0bc70:byte
extern unk_c0bc74:byte
extern unk_c0de38:byte
public _ZN9CPopCycle24GetCurrentPercOther_PedsEv
public loc_61038b
public loc_610393
public loc_6103b3
.text segment byte public use32 'CODE'
_ZN9CPopCycle24GetCurrentPercOther_PedsEv:
sub esp, 8
fld dword ptr ds:[_ZN8CWeather4RainE]
mov ecx, dword ptr ds:[unk_c0bc70]
fsqrt
mov eax, dword ptr ds:[unk_c0bc74]
lea eax, [ecx + eax*2]
lea edx, [eax + eax*4]
mov eax, dword ptr ds:[currentPopcycleGroup]
movzx ecx, byte ptr [eax + edx*4 + unk_c0de38]
mov dword ptr [esp + 4], ecx
fmul dword ptr ds:[unk_858c98]
fsubr dword ptr ds:[fOne]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
je short loc_610393
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_610393
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_610393
mov eax, dword ptr [eax + 058Ch]
test eax, eax
je short loc_610393
movsx eax, word ptr [eax + 022h]
cmp eax, 01A4h
je short loc_61038b
cmp eax, 01B6h
jne short loc_610393
loc_61038b:
db 0C7h,044h,024h,00h,00h,00h,080h,03Fh ; mov dword ptr [esp], 0x3f800000
loc_610393:
call near ptr _ZN7CDarkel13FrenzyOnGoingEv
test al, al
je short loc_6103b3
fld dword ptr ds:[fOne]
fild dword ptr [esp + 4]
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
add esp, 8
ret
loc_6103b3:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fild dword ptr [esp + 4]
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
