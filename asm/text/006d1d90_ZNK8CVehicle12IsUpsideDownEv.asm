.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858cac:byte
public _ZNK8CVehicle12IsUpsideDownEv
public loc_6d1dc4
.text segment byte public use32 'CODE'
_ZNK8CVehicle12IsUpsideDownEv:
sub esp, 0Ch
mov ecx, dword ptr [ecx + 014h]
add ecx, 020h
mov eax, dword ptr [ecx]
mov edx, dword ptr [ecx + 4]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr [ecx + 8]
mov dword ptr [esp + 8], eax
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858cac]
mov dword ptr [esp + 4], edx
fnstsw ax
test ah, 041h
jp short loc_6d1dc4
mov al, 1
add esp, 0Ch
ret
loc_6d1dc4:
xor al, al
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
