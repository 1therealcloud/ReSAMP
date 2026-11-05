.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4DFDE0
public loc_4dfdfe
public loc_4dfe03
.text segment byte public use32 'CODE'
_sub_4DFDE0:
mov al, byte ptr [ecx + 014h]
test al, al
je short loc_4dfdfe
movzx eax, word ptr [esp + 4]
movsx edx, word ptr [ecx + 0Ch]
cmp eax, edx
jl short loc_4dfe03
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], 0
loc_4dfdfe:
xor eax, eax
ret 8
loc_4dfe03:
mov edx, dword ptr [ecx]
imul eax, eax, 012D4h
mov edx, dword ptr [eax + edx*1 + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [esi], edx
mov edx, dword ptr [ecx]
mov eax, dword ptr [eax + edx*1]
add eax, dword ptr [ecx + 01Ch]
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
