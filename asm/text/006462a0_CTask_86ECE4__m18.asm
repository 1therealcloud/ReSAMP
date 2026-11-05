.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86ECE4__m18
public loc_6462b5
public loc_6462c4
.text segment byte public use32 'CODE'
CTask_86ECE4__m18:
cmp dword ptr [esp + 8], 2
jne short loc_6462c4
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
je short loc_6462b5
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_6462b5:
mov eax, dword ptr [ecx + 010h]
and byte ptr [eax + 0614h], 0F7h
mov al, 1
ret 0Ch
loc_6462c4:
xor al, al
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
