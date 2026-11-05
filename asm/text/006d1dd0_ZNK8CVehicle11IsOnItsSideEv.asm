.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c98:byte
extern unk_858c9c:byte
public _ZNK8CVehicle11IsOnItsSideEv
public loc_6d1e12
.text segment byte public use32 'CODE'
_ZNK8CVehicle11IsOnItsSideEv:
sub esp, 0Ch
mov eax, dword ptr [ecx + 014h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], eax
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858c98]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov dword ptr [esp + 4], edx
fnstsw ax
test ah, 1
je short loc_6d1e12
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858c9c]
fnstsw ax
test ah, 041h
jnp short loc_6d1e12
xor al, al
add esp, 0Ch
ret
loc_6d1e12:
mov al, 1
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
