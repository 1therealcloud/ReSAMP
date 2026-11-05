.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_965554:byte
public sub_4103d0
public loc_4103e4
public loc_41041d
.text segment byte public use32 'CODE'
sub_4103d0:
mov eax, dword ptr ds:[unk_965554]
test eax, eax
mov ecx, dword ptr [esp + 8]
jne short loc_4103e4
mov al, byte ptr [ecx + 02Bh]
test al, al
jne short loc_41041d
loc_4103e4:
mov edx, dword ptr [esp + 4]
fld dword ptr [edx]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jnp short loc_41041d
fld dword ptr [edx]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 041h
je short loc_41041d
fld dword ptr [edx + 4]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 5
jnp short loc_41041d
fld dword ptr [edx + 4]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 041h
je short loc_41041d
mov byte ptr [ecx + 029h], 1
loc_41041d:
ret
db 090h,090h
.text ends
end
