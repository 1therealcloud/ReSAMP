.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_617C60
public loc_617c75
public loc_617c84
public loc_617c8c
.text segment byte public use32 'CODE'
_sub_617C60:
mov edx, dword ptr [ecx + 0Ch]
push ebx
push esi
xor eax, eax
test edx, edx
push edi
jle short loc_617c84
mov esi, dword ptr [ecx + 010h]
mov edi, dword ptr [esp + 010h]
mov ecx, esi
loc_617c75:
mov ebx, dword ptr [ecx]
cmp dword ptr [ebx + 8], edi
je short loc_617c8c
inc eax
add ecx, 4
cmp eax, edx
jl short loc_617c75
loc_617c84:
pop edi
pop esi
xor eax, eax
pop ebx
ret 4
loc_617c8c:
mov eax, dword ptr [esi + eax*4]
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
