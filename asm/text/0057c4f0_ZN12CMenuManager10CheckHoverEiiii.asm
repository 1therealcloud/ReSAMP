.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CMenuManager10CheckHoverEiiii
public loc_57c519
.text segment byte public use32 'CODE'
_ZN12CMenuManager10CheckHoverEiiii:
mov eax, dword ptr [ecx + 0BCh]
cmp eax, dword ptr [esp + 4]
jle short loc_57c519
cmp eax, dword ptr [esp + 8]
jge short loc_57c519
mov ecx, dword ptr [ecx + 0C0h]
cmp ecx, dword ptr [esp + 0Ch]
jle short loc_57c519
cmp ecx, dword ptr [esp + 010h]
jge short loc_57c519
mov al, 1
ret 010h
loc_57c519:
xor al, al
ret 010h
db 090h,090h
.text ends
end
