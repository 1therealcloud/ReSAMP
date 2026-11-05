.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_4ec4d0
public loc_4ec4f1
public loc_4ec4f7
public loc_4ec516
public loc_4ec545
public loc_4ec54a
.text segment byte public use32 'CODE'
sub_4ec4d0:
movzx eax, byte ptr [esp + 4]
shl eax, 5
add ecx, eax
mov eax, dword ptr [ecx + 09Ch]
test eax, eax
je short loc_4ec4f7
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4ec4f1
lea eax, [ecx + 030h]
ret 4
loc_4ec4f1:
add eax, 4
ret 4
loc_4ec4f7:
mov edx, dword ptr [ecx + 090h]
add ecx, 090h
mov eax, 0C47A0000h
cmp edx, eax
jne short loc_4ec516
cmp dword ptr [ecx + 4], eax
jne short loc_4ec516
cmp dword ptr [ecx + 8], eax
je short loc_4ec54a
loc_4ec516:
fld dword ptr [ecx]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4ec545
fld dword ptr [ecx + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4ec545
fld dword ptr [ecx + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_4ec54a
loc_4ec545:
mov eax, ecx
ret 4
loc_4ec54a:
xor eax, eax
ret 4
db 090h
.text ends
end
