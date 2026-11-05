.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B33B0
public loc_5b33cc
.text segment byte public use32 'CODE'
_sub_5B33B0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_5b33cc
xor eax, eax
mov ax, word ptr [ecx + 012h]
and eax, 097FFh
or eax, 01000h
mov word ptr [ecx + 012h], ax
loc_5b33cc:
ret 4
db 090h
.text ends
end
