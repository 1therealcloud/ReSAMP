.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z23FindPlayerCentreOfWorldi:near
extern _ZN6CClock10CurrentDayE:byte
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern _ZN9CPopCycle17UpdatePercentagesEv:near
extern _ZN9CTheZones11GetZoneInfoEPK7CVectorPP5CZone:near
extern currentPopcycleGroup:byte
extern sub_6104b0:near
extern sub_610560:near
extern unk_858f4c:byte
extern unk_c0bc5c:byte
extern unk_c0bc64:byte
extern unk_c0bc70:byte
extern unk_c0bc74:byte
public _ZN9CPopCycle6UpdateEv
public loc_610c0c
public loc_610c18
public loc_610c26
public loc_610c32
public loc_610c3e
public loc_610c86
public loc_610cab
public loc_610d0c
.text segment byte public use32 'CODE'
_ZN9CPopCycle6UpdateEv:
movzx eax, byte ptr ds:[_ZN6CClock10CurrentDayE]
mov cl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
sub esp, 0Ch
cmp eax, 7
db 077h,039h ; ja 0x610c3e
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x610d0c]
dd offset loc_610d0c
loc_610c0c:
mov dword ptr ds:[unk_c0bc70], 1
jmp short loc_610c3e
loc_610c18:
cmp cl, 014h
sbb eax, eax
neg eax
mov dword ptr ds:[unk_c0bc70], eax
jmp short loc_610c3e
loc_610c26:
mov dword ptr ds:[unk_c0bc70], 0
jmp short loc_610c3e
loc_610c32:
cmp cl, 014h
sbb edx, edx
inc edx
mov dword ptr ds:[unk_c0bc70], edx
loc_610c3e:
movzx eax, cl
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
shr eax, 1
push ecx
mov dword ptr ds:[unk_c0bc74], eax
call near ptr _Z23FindPlayerCentreOfWorldi
mov edx, dword ptr [eax]
mov dword ptr [esp + 4], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 8], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], edx
fld dword ptr [esp + 0Ch]
add esp, 4
fcomp dword ptr ds:[unk_858f4c]
fnstsw ax
test ah, 5
jnp short loc_610c86
mov eax, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
test eax, eax
jne short loc_610cab
loc_610c86:
db 08Dh,044h,024h,00h ; lea eax, [esp]
push offset unk_c0bc64
push eax
call near ptr _ZN9CTheZones11GetZoneInfoEPK7CVectorPP5CZone
xor ecx, ecx
mov dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE], eax
mov cl, byte ptr [eax + 0Fh]
add esp, 8
and ecx, 01Fh
mov dword ptr ds:[currentPopcycleGroup], ecx
loc_610cab:
call near ptr _ZN9CPopCycle17UpdatePercentagesEv
call near ptr sub_6104b0
call near ptr sub_610560
mov ecx, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
movzx edx, byte ptr [ecx + 8]
movzx eax, byte ptr [ecx + 9]
add eax, edx
movzx edx, byte ptr [ecx + 7]
add eax, edx
movzx edx, byte ptr [ecx + 6]
add eax, edx
movzx edx, byte ptr [ecx + 5]
add eax, edx
movzx edx, byte ptr [ecx + 4]
add eax, edx
movzx edx, byte ptr [ecx + 3]
add eax, edx
movzx edx, byte ptr [ecx + 2]
add eax, edx
movzx edx, byte ptr [ecx + 1]
movzx ecx, byte ptr [ecx]
add eax, edx
add eax, ecx
cmp eax, 014h
setg dl
mov byte ptr ds:[unk_c0bc5c], dl
add esp, 0Ch
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_610d0c:
dd offset loc_610c0c
dd offset loc_610c18
dd offset loc_610c26
dd offset loc_610c26
dd offset loc_610c26
dd offset loc_610c26
dd offset loc_610c32
dd offset loc_610c0c
nop
nop
nop
nop
.text ends
end
