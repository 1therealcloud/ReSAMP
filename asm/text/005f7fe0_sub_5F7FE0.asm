.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f6ae0:near
public _sub_5F7FE0
public loc_5f7ff0
.text segment byte public use32 'CODE'
_sub_5F7FE0:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov ebx, ecx
xor esi, esi
lea edi, [ebp + 4]
nop
loc_5f7ff0:
mov eax, dword ptr [edi]
push esi
push eax
mov ecx, ebx
call near ptr sub_5f6ae0
inc esi
add edi, 4
cmp esi, 8
jl short loc_5f7ff0
mov ecx, dword ptr [ebp]
pop edi
mov dword ptr [ebx], ecx
mov edx, dword ptr [ebp + 024h]
pop esi
pop ebp
mov dword ptr [ebx + 024h], edx
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
