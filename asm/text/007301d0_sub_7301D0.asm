.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_7301D0
public loc_7301e0
public loc_7301f4
.text segment byte public use32 'CODE'
_sub_7301D0:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
push edi
xor ebx, ebx
xor edi, edi
cmp eax, ebx
jle short loc_7301f4
loc_7301e0:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, dword ptr [esi + 010h]
inc edi
cmp edi, eax
jl short loc_7301e0
loc_7301f4:
pop edi
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 0Ch], ebx
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
