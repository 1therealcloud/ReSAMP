.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_730B00
public loc_730b24
.text segment byte public use32 'CODE'
_sub_730B00:
mov eax, dword ptr [ecx + 0Ch]
mov edx, dword ptr [ecx + 8]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [ecx + 010h]
cmp eax, edx
jge short loc_730b24
mov edx, dword ptr [ecx + 014h]
push esi
mov esi, dword ptr [esp + 8]
mov dword ptr [edx + eax*4], esi
inc dword ptr [ecx + 010h]
mov al, 1
pop esi
ret 4
loc_730b24:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
