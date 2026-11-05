.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858a10:byte
public _ZN6CStats17CheckForThresholdEPff
public loc_55961c
public loc_559625
.text segment byte public use32 'CODE'
_ZN6CStats17CheckForThresholdEPff:
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx]
xor dl, dl
fadd dword ptr ds:[unk_858a10]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 5
jnp short loc_55961c
fld dword ptr [ecx]
fsub dword ptr ds:[unk_858a10]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 041h
jne short loc_559625
loc_55961c:
mov edx, dword ptr [esp + 8]
mov al, 1
mov dword ptr [ecx], edx
ret
loc_559625:
mov al, dl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
