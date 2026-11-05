.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGarages8aGaragesE:byte
public CGarages__ChangeGarageType
public loc_4476f6
public loc_4476fe
public loc_4476ff
.text segment byte public use32 'CODE'
CGarages__ChangeGarageType:
movsx eax, word ptr [esp + 4]
mov cl, byte ptr [esp + 8]
imul eax, eax, 0D8h
add eax, offset _ZN8CGarages8aGaragesE
cmp cl, 2
mov byte ptr [eax + 04Ch], cl
jb short loc_4476f6
cmp cl, 5
jbe short loc_4476ff
cmp cl, 02Bh
je short loc_4476fe
loc_4476f6:
xor ecx, ecx
mov byte ptr [eax + 04Dh], cl
mov dword ptr [eax + 038h], ecx
loc_4476fe:
ret
loc_4476ff:
mov cl, byte ptr [eax + 04Dh]
test cl, cl
jne short loc_4476fe
mov byte ptr [eax + 04Dh], 1
mov dword ptr [eax + 038h], 03F800000h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
