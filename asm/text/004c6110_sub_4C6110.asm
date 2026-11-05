.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4C6110
public loc_4c6125
public loc_4c6135
.text segment byte public use32 'CODE'
_sub_4C6110:
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx]
push esi
xor esi, esi
test eax, eax
jle short loc_4c6135
push ebp
mov ebp, dword ptr [esp + 010h]
push edi
lea edi, [ebx + 4]
loc_4c6125:
mov ecx, edi
call ebp
mov eax, dword ptr [ebx]
inc esi
add edi, 028h
cmp esi, eax
jl short loc_4c6125
pop edi
pop ebp
loc_4c6135:
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
