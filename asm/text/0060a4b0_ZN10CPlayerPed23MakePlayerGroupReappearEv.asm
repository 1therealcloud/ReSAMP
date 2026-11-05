.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK19CPedGroupMembership9GetMemberEi:near
extern unk_c09928:byte
extern unk_c0bc08:byte
public _ZN10CPlayerPed23MakePlayerGroupReappearEv
public loc_60a4c0
public loc_60a505
public loc_60a525
.text segment byte public use32 'CODE'
_ZN10CPlayerPed23MakePlayerGroupReappearEv:
push esi
push edi
mov edi, ecx
xor esi, esi
jmp short loc_60a4c0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_60a4c0:
mov eax, dword ptr [edi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
push esi
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
test eax, eax
je short loc_60a525
cmp byte ptr [eax + 0484h], 2
je short loc_60a525
mov ecx, dword ptr [eax + 01Ch]
mov edx, dword ptr [eax + 046Ch]
or ecx, 080h
test dh, 1
mov dword ptr [eax + 01Ch], ecx
jne short loc_60a505
or ecx, 1
mov dword ptr [eax + 01Ch], ecx
loc_60a505:
movzx ecx, byte ptr [esi + unk_c0bc08]
mov edx, dword ptr [eax + 0474h]
shl ecx, 0Eh
xor ecx, edx
and ecx, 04000h
xor edx, ecx
mov dword ptr [eax + 0474h], edx
loc_60a525:
inc esi
cmp esi, 7
jl short loc_60a4c0
pop edi
pop esi
ret
db 090h,090h
.text ends
end
