.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4EEA80
public loc_4eea9b
.text segment byte public use32 'CODE'
dummy_4EEA80:
fld dword ptr [esp + 4]
fsub dword ptr [esp + 8]
fabs
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_4eea9b
mov eax, 1
ret
loc_4eea9b:
xor eax, eax
ret
db 090h,090h
.text ends
end
