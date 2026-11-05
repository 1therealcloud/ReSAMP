.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskSimpleCarGetIn__m18
public loc_646795
public loc_64679a
.text segment byte public use32 'CODE'
CTaskSimpleCarGetIn__m18:
cmp dword ptr [esp + 8], 2
jne short loc_64679a
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
je short loc_646795
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_646795:
mov al, 1
ret 0Ch
loc_64679a:
xor al, al
ret 0Ch
db 090h
.text ends
end
