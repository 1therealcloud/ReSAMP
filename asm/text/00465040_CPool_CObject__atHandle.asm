.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CPool_CObject__atHandle
public loc_465064
.text segment byte public use32 'CODE'
_CPool_CObject__atHandle:
mov edx, dword ptr [esp + 4]
push ebx
push esi
mov esi, dword ptr [ecx + 4]
mov eax, edx
sar eax, 8
mov bl, byte ptr [eax + esi*1]
pop esi
db 03Ah,0DAh ; cmp bl, dl
pop ebx
jne short loc_465064
mov edx, dword ptr [ecx]
imul eax, eax, 019Ch
add eax, edx
ret 4
loc_465064:
xor eax, eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
