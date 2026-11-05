.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_622790
public loc_6227a4
public loc_6227b4
.text segment byte public use32 'CODE'
dummy_622790:
mov eax, dword ptr [esp + 4]
mov ax, word ptr [eax + 02Ch]
cmp ax, 015Ch
je short loc_6227a4
cmp ax, 015Eh
jne short loc_6227b4
loc_6227a4:
mov eax, dword ptr [esp + 8]
mov byte ptr [eax + 014h], 1
mov dword ptr [eax + 018h], 0
ret
loc_6227b4:
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx + 018h], 0
ret
.text ends
end
