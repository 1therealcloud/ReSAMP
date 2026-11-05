.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4C61D0
public loc_4c61e5
public loc_4c61f5
.text segment byte public use32 'CODE'
_sub_4C61D0:
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx]
push esi
xor esi, esi
test eax, eax
jle short loc_4c61f5
push ebp
mov ebp, dword ptr [esp + 010h]
push edi
lea edi, [ebx + 4]
loc_4c61e5:
mov ecx, edi
call ebp
mov eax, dword ptr [ebx]
inc esi
add edi, 040h
cmp esi, eax
jl short loc_4c61e5
pop edi
pop ebp
loc_4c61f5:
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
