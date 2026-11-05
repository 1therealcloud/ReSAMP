.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public sub_61c420
public loc_61c458
.text segment byte public use32 'CODE'
sub_61c420:
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_61c458
mov eax, dword ptr [ecx + 010h]
test eax, eax
je short loc_61c458
fld dword ptr [eax + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_61c458
mov al, byte ptr [ecx + 019h]
test al, al
jne short loc_61c458
cmp word ptr [ecx + 0Eh], 0
jg short loc_61c458
xor eax, eax
ret
loc_61c458:
mov eax, 1
ret
db 090h,090h
.text ends
end
