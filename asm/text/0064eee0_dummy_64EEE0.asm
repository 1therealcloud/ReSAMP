.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public dummy_64EEE0
public loc_64eefd
.text segment byte public use32 'CODE'
dummy_64EEE0:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_64eefd
mov eax, 1
ret
loc_64eefd:
xor eax, eax
ret
.text ends
end
