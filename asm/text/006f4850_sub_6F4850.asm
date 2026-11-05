.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_872308:byte
public _sub_6F4850
public loc_6f486e
.text segment byte public use32 'CODE'
_sub_6F4850:
fld dword ptr [ecx + 010h]
fsub dword ptr [ecx + 0Ch]
fabs
fcomp dword ptr ds:[unk_872308]
fnstsw ax
test ah, 041h
jne short loc_6f486e
mov eax, dword ptr [ecx + 0Ch]
mov dword ptr [ecx + 010h], eax
mov al, 1
ret
loc_6f486e:
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [ecx + 010h], edx
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
