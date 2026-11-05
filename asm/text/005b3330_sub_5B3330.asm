.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B3330
public loc_5b334c
.text segment byte public use32 'CODE'
_sub_5B3330:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_5b334c
xor eax, eax
mov ax, word ptr [ecx + 012h]
and eax, 0AFFFh
or eax, 02800h
mov word ptr [ecx + 012h], ax
loc_5b334c:
ret 4
db 090h
.text ends
end
