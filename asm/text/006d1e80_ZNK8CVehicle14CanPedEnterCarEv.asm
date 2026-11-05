.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b1c:byte
extern unk_858ef4:byte
extern unk_863244:byte
public _ZNK8CVehicle14CanPedEnterCarEv
public loc_6d1ec8
public loc_6d1f20
public loc_6d1f26
.text segment byte public use32 'CODE'
_ZNK8CVehicle14CanPedEnterCarEv:
sub esp, 0Ch
mov eax, dword ptr [ecx + 014h]
add eax, 020h
mov edx, dword ptr [eax]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], eax
cmp dword ptr [ecx + 0590h], 9
mov dword ptr [esp + 4], edx
je short loc_6d1ec8
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jp short loc_6d1ec8
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858ef4]
fnstsw ax
test ah, 1
je short loc_6d1f20
loc_6d1ec8:
fld dword ptr [ecx + 04Ch]
fld dword ptr [ecx + 048h]
fld dword ptr [ecx + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_863244]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_6d1f20
fld dword ptr [ecx + 058h]
fld dword ptr [ecx + 054h]
fld dword ptr [ecx + 050h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_863244]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_6d1f26
loc_6d1f20:
xor al, al
add esp, 0Ch
ret
loc_6d1f26:
mov al, 1
add esp, 0Ch
ret
db 090h,090h,090h,090h
.text ends
end
