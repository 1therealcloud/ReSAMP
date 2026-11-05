.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_730300
public loc_730325
.text segment byte public use32 'CODE'
_sub_730300:
mov eax, dword ptr [ecx + 010h]
mov edx, dword ptr [ecx + 8]
push esi
mov esi, dword ptr [ecx + 0Ch]
inc esi
cmp eax, edx
mov dword ptr [ecx + 0Ch], esi
jge short loc_730325
mov esi, dword ptr [esp + 8]
mov edx, dword ptr [ecx + 014h]
mov dword ptr [edx + eax*4], esi
inc dword ptr [ecx + 010h]
mov al, 1
pop esi
ret 4
loc_730325:
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
