.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskSimpleCarAlign__m18
public loc_645c65
public loc_645c6a
.text segment byte public use32 'CODE'
CTaskSimpleCarAlign__m18:
cmp dword ptr [esp + 8], 2
jne short loc_645c6a
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
je short loc_645c65
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_645c65:
mov al, 1
ret 0Ch
loc_645c6a:
xor al, al
ret 0Ch
db 090h
.text ends
end
