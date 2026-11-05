.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858a48:byte
extern unk_858b40:byte
extern unk_871a78:byte
extern unk_871a7c:byte
extern unk_871a80:byte
extern unk_871a84:byte
extern unk_871a88:byte
extern unk_871a8c:byte
extern unk_871a90:byte
extern unk_871a94:byte
extern unk_871a98:byte
extern unk_871a9c:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN6CPlane18AreWeInNoPlaneZoneEv
public loc_6ccab1
public loc_6ccab6
public loc_6ccb55
public loc_6ccb99
public loc_6ccb9f
.text segment byte public use32 'CODE'
_ZN6CPlane18AreWeInNoPlaneZoneEv:
mov eax, dword ptr ds:[unk_b6f03c]
sub esp, 0Ch
test eax, eax
je short loc_6ccab1
add eax, 030h
jmp short loc_6ccab6
loc_6ccab1:
mov eax, offset unk_b6f02c
loc_6ccab6:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsub dword ptr ds:[unk_871a9c]
mov dword ptr [esp + 4], edx
fld dword ptr [esp + 4]
mov dword ptr [esp + 8], eax
fsub dword ptr ds:[unk_871a98]
fld dword ptr [esp + 8]
fsub dword ptr ds:[unk_858b40]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_858a48]
fnstsw ax
test ah, 5
jnp near ptr loc_6ccb99
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_871a94]
fnstsw ax
test ah, 041h
jne short loc_6ccb55
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_871a90]
fnstsw ax
test ah, 5
jp short loc_6ccb55
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_871a8c]
fnstsw ax
test ah, 041h
jne short loc_6ccb55
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_871a88]
fnstsw ax
test ah, 5
jnp short loc_6ccb99
loc_6ccb55:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_871a84]
fnstsw ax
test ah, 041h
jne short loc_6ccb9f
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_871a80]
fnstsw ax
test ah, 5
jp short loc_6ccb9f
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_871a7c]
fnstsw ax
test ah, 041h
jne short loc_6ccb9f
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_871a78]
fnstsw ax
test ah, 5
jp short loc_6ccb9f
loc_6ccb99:
mov al, 1
add esp, 0Ch
ret
loc_6ccb9f:
xor al, al
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
