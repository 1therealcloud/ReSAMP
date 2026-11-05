.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPool_SetNotFreeAt
public loc_404987
.text segment byte public use32 'CODE'
CPool_SetNotFreeAt:
mov al, byte ptr [esp + 8]
test al, al
je short loc_404987
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [esp + 4]
add eax, ecx
or byte ptr [eax], 080h
ret 8
loc_404987:
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
mov cl, byte ptr [eax + edx*1]
add eax, edx
and cl, 07Fh
mov byte ptr [eax], cl
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
