.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fAircraftMaxHeight:byte
extern unk_871aa0:byte
extern unk_871aa4:byte
extern unk_871aa8:byte
extern unk_871aac:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN6CPlane21AreWeInNoBigPlaneZoneEv
public loc_6ccbc1
public loc_6ccbc6
public loc_6ccc3c
public loc_6ccc42
.text segment byte public use32 'CODE'
_ZN6CPlane21AreWeInNoBigPlaneZoneEv:
mov eax, dword ptr ds:[unk_b6f03c]
sub esp, 0Ch
test eax, eax
je short loc_6ccbc1
add eax, 030h
jmp short loc_6ccbc6
loc_6ccbc1:
mov eax, offset unk_b6f02c
loc_6ccbc6:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsub dword ptr ds:[unk_871aac]
mov dword ptr [esp + 4], edx
fld dword ptr [esp + 4]
mov eax, dword ptr [eax + 8]
fsub dword ptr ds:[unk_871aa8]
mov dword ptr [esp + 8], eax
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[fAircraftMaxHeight]
fnstsw ax
test ah, 5
jnp short loc_6ccc3c
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsub dword ptr ds:[unk_871aa4]
fld dword ptr [esp + 4]
fsub dword ptr ds:[unk_871aa0]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[fAircraftMaxHeight]
fnstsw ax
test ah, 5
jp short loc_6ccc42
loc_6ccc3c:
mov al, 1
add esp, 0Ch
ret
loc_6ccc42:
xor al, al
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
