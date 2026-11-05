.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4B7ED0
public loc_4b7edb
.text segment byte public use32 'CODE'
_sub_4B7ED0:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_4b7edb
add eax, 030h
ret
loc_4b7edb:
lea eax, [ecx + 4]
ret
db 090h
.text ends
end
