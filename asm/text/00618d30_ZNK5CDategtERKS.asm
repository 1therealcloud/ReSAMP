.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK5CDategtERKS_
public loc_618d77
public loc_618d7d
.text segment byte public use32 'CODE'
_ZNK5CDategtERKS_:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 014h]
push esi
mov esi, dword ptr [eax + 014h]
cmp edx, esi
ja short loc_618d77
jne short loc_618d7d
mov edx, dword ptr [ecx + 010h]
mov esi, dword ptr [eax + 010h]
cmp edx, esi
ja short loc_618d77
jne short loc_618d7d
mov edx, dword ptr [ecx + 0Ch]
mov esi, dword ptr [eax + 0Ch]
cmp edx, esi
ja short loc_618d77
jne short loc_618d7d
mov edx, dword ptr [ecx + 8]
mov esi, dword ptr [eax + 8]
cmp edx, esi
ja short loc_618d77
jne short loc_618d7d
mov edx, dword ptr [ecx + 4]
mov esi, dword ptr [eax + 4]
cmp edx, esi
ja short loc_618d77
jne short loc_618d7d
mov ecx, dword ptr [ecx]
cmp ecx, dword ptr [eax]
jbe short loc_618d7d
loc_618d77:
mov al, 1
pop esi
ret 4
loc_618d7d:
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
