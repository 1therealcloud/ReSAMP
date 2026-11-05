.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z29RpAnimBlendGetNextAssociationP21CAnimBlendAssociation:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern aParachute:byte
extern strcasecmp:near
extern sub_4d6a70:near
public sub_6011b0
public loc_6011f0
public loc_60121f
public loc_601223
.text segment byte public use32 'CODE'
sub_6011b0:
mov eax, dword ptr [ecx]
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
cmp dword ptr [ecx + eax*1 + 05A0h], 02Eh
push esi
jne short loc_60121f
test byte ptr [eax + 046Ch], 1
jne short loc_60121f
mov ecx, dword ptr [eax + 040h]
test ch, 1
jne short loc_60121f
mov edx, dword ptr [eax + 018h]
push 010h
push edx
call near ptr sub_4d6a70
mov esi, eax
add esp, 8
test esi, esi
je short loc_60121f
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6011f0:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + 0Ch]
shl eax, 5
add eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
push offset aParachute
push eax
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_601223
push esi
call near ptr _Z29RpAnimBlendGetNextAssociationP21CAnimBlendAssociation
mov esi, eax
add esp, 4
test esi, esi
jne short loc_6011f0
loc_60121f:
xor al, al
pop esi
ret
loc_601223:
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
