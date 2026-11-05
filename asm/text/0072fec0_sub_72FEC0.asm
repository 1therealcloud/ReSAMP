.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72FEC0
public loc_72fed0
public loc_72fee4
.text segment byte public use32 'CODE'
_sub_72FEC0:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
push edi
xor ebx, ebx
xor edi, edi
cmp eax, ebx
jle short loc_72fee4
loc_72fed0:
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, dword ptr [esi + 014h]
inc edi
cmp edi, eax
jl short loc_72fed0
loc_72fee4:
pop edi
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 010h], ebx
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
