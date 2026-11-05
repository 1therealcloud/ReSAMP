.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern g_blendDistInv_:byte
extern unk_858b1c:byte
extern unk_858c58:byte
extern unk_858ef4:byte
extern unk_858fc0:byte
public _ZNK8CVehicle16CanPedStepOutCarEb
public loc_6d1fa4
public loc_6d1fd0
public loc_6d1fd8
public loc_6d2026
.text segment byte public use32 'CODE'
_ZNK8CVehicle16CanPedStepOutCarEb:
sub esp, 0Ch
mov eax, dword ptr [ecx + 014h]
add eax, 020h
mov edx, dword ptr [eax]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], eax
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858b1c]
mov dword ptr [esp + 4], edx
fnstsw ax
test ah, 041h
jp short loc_6d1fd8
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858ef4]
fnstsw ax
test ah, 1
jne short loc_6d1fd8
fld dword ptr [ecx + 04Ch]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
je short loc_6d1fd0
fld dword ptr [ecx + 048h]
fld dword ptr [ecx + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
je short loc_6d1fd0
loc_6d1fa4:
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
fcomp dword ptr ds:[unk_858fc0]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_6d2026
loc_6d1fd0:
xor al, al
add esp, 0Ch
ret 4
loc_6d1fd8:
cmp dword ptr [ecx + 0590h], 5
je short loc_6d2026
mov al, byte ptr [esp + 010h]
test al, al
jne short loc_6d1fa4
fld dword ptr [ecx + 048h]
fld dword ptr [ecx + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
je short loc_6d1fd0
fld dword ptr [ecx + 04Ch]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
jne short loc_6d1fa4
xor al, al
add esp, 0Ch
ret 4
loc_6d2026:
mov al, 1
add esp, 0Ch
ret 4
db 090h,090h
.text ends
end
