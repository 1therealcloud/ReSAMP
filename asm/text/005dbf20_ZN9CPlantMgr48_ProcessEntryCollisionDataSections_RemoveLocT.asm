.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPlantLocTri7ReleaseEv:near
extern _ZN15ProcObjectMan_c20ProcessTriangleAddedEP12CPlantLocTri:near
extern _ZN7CEntity11GetColModelEv:near
extern g_procObjMan:byte
extern unk_858b8c:byte
extern unk_859aa4:byte
public _ZN9CPlantMgr48_ProcessEntryCollisionDataSections_RemoveLocTrisEP17CPlantColEntEntryRK7CVectoriii
public loc_5dbf50
public loc_5dbf78
public loc_5dbf93
public loc_5dc1f8
public loc_5dc20a
.text segment byte public use32 'CODE'
_ZN9CPlantMgr48_ProcessEntryCollisionDataSections_RemoveLocTrisEP17CPlantColEntEntryRK7CVectoriii:
sub esp, 06Ch
push ebx
mov ebx, dword ptr [esp + 074h]
mov ecx, dword ptr [ebx]
push edi
call near ptr _ZN7CEntity11GetColModelEv
mov edi, dword ptr [esp + 084h]
cmp edi, dword ptr [esp + 088h]
jg near ptr loc_5dc20a
push ebp
mov ebp, dword ptr [esp + 080h]
push esi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5dbf50:
mov eax, dword ptr [ebx + 4]
mov esi, dword ptr [eax + edi*4]
test esi, esi
je short loc_5dbf78
mov al, byte ptr [esi + 048h]
test al, 2
je short loc_5dbf78
test al, 4
jne short loc_5dbf78
push esi
mov ecx, offset g_procObjMan
call near ptr _ZN15ProcObjectMan_c20ProcessTriangleAddedEP12CPlantLocTri
test al, al
je short loc_5dbf78
or byte ptr [esi + 048h], 4
loc_5dbf78:
mov eax, dword ptr [esp + 088h]
cmp eax, 0FAFAFAFAh
je short loc_5dbf93
mov ecx, edi
and ecx, 7
cmp eax, ecx
jne near ptr loc_5dc1f8
loc_5dbf93:
mov edx, dword ptr [ebx + 4]
mov ecx, dword ptr [edx + edi*4]
test ecx, ecx
je near ptr loc_5dc1f8
fld dword ptr [ebp]
fsub dword ptr [ecx]
fld dword ptr [ebp + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [ebp + 8]
fsub dword ptr [ecx + 8]
fld dword ptr [ebp]
fsub dword ptr [ecx + 0Ch]
fstp dword ptr [esp + 010h]
fld dword ptr [ebp + 4]
fsub dword ptr [ecx + 010h]
fstp dword ptr [esp + 014h]
fld dword ptr [ebp + 8]
fsub dword ptr [ecx + 014h]
fstp dword ptr [esp + 018h]
fld dword ptr [ebp]
fsub dword ptr [ecx + 018h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [ebp + 4]
fsub dword ptr [ecx + 01Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [ebp + 8]
fsub dword ptr [ecx + 020h]
fstp dword ptr [esp + 024h]
fld dword ptr [ebp]
fsub dword ptr [ecx + 024h]
fstp dword ptr [esp + 028h]
fld dword ptr [ebp + 4]
fsub dword ptr [ecx + 028h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [ebp + 8]
fsub dword ptr [ecx + 02Ch]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 010h]
fadd st(0), st(3)
fld dword ptr [esp + 014h]
fadd st(0), st(3)
fld dword ptr [esp + 018h]
fadd st(0), st(3)
fstp dword ptr [esp + 060h]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 014h]
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 06Ch]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 06Ch]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 01Ch]
fadd st(0), st(3)
fld dword ptr [esp + 020h]
fadd st(0), st(3)
fld dword ptr [esp + 024h]
fadd st(0), st(3)
fstp dword ptr [esp + 078h]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 078h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 054h]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 1
fstp st(0)
jne near ptr loc_5dc1f8
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 1
jne near ptr loc_5dc1f8
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 1
jne near ptr loc_5dc1f8
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 1
jne near ptr loc_5dc1f8
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 03Ch]
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 038h]
faddp st(1), st(0)
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 034h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 1
jne short loc_5dc1f8
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 048h]
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 044h]
faddp st(1), st(0)
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 040h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 1
jne short loc_5dc1f8
fld dword ptr [esp + 054h]
fmul dword ptr [esp + 054h]
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 050h]
faddp st(1), st(0)
fld dword ptr [esp + 04Ch]
fmul dword ptr [esp + 04Ch]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 1
jne short loc_5dc1f8
call near ptr _ZN12CPlantLocTri7ReleaseEv
mov eax, dword ptr [ebx + 4]
mov dword ptr [eax + edi*4], 0
loc_5dc1f8:
mov eax, dword ptr [esp + 090h]
inc edi
cmp edi, eax
jle near ptr loc_5dbf50
pop esi
pop ebp
loc_5dc20a:
pop edi
pop ebx
add esp, 06Ch
ret
.text ends
end
