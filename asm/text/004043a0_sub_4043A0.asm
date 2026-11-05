.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4043A0
public loc_4043ab
.text segment byte public use32 'CODE'
_sub_4043A0:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_4043ab
add eax, 030h
ret
loc_4043ab:
lea eax, [ecx + 4]
ret
db 090h
.text ends
end
