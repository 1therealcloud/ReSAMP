.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
public _sub_7304B0
public loc_7304d8
public loc_7304ed
public loc_7304ff
.text segment byte public use32 'CODE'
_sub_7304B0:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, ecx
cmp ebx, dword ptr [esi]
je short loc_7304ff
lea eax, [ebx*4]
push edi
push eax
call near ptr _Znwj
mov ecx, dword ptr [esi + 4]
mov edi, eax
add esp, 4
xor eax, eax
test ecx, ecx
jle short loc_7304ed
loc_7304d8:
cmp eax, ebx
jge short loc_7304ed
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx + eax*4]
mov dword ptr [edi + eax*4], edx
mov ecx, dword ptr [esi + 4]
inc eax
cmp eax, ecx
jl short loc_7304d8
loc_7304ed:
mov eax, dword ptr [esi + 8]
push eax
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 8], edi
mov dword ptr [esi], ebx
pop edi
loc_7304ff:
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
