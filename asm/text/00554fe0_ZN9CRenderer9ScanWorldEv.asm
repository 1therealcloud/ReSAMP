.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _ZN10CWorldScan9ScanWorldEP5RwV2diPFviiE:near
extern _ZN18CVisibilityPlugins19InitAlphaEntityListEv:near
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN9CRenderer14ScanSectorListEii:near
extern _ZN9CRenderer17m_loadingPriorityE:byte
extern _ZN9CRenderer19ScanBigBuildingListEii:near
extern a1:byte
extern fOne:byte
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b48:byte
extern unk_858b4c:byte
extern unk_858cc4:byte
extern unk_858fd8:byte
extern unk_8599d0:byte
extern unk_863e18:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f97c:byte
extern unk_b6f9ac:byte
extern unk_b6f9b0:byte
extern unk_b6f9b4:byte
extern unk_b745c8:byte
extern unk_b7687c:byte
extern unk_b76880:byte
extern unk_b76884:byte
extern unk_b76888:byte
extern unk_b7688c:byte
extern unk_b76890:byte
extern unk_b76894:byte
public _ZN9CRenderer9ScanWorldEv
public loc_554ff7
public loc_555003
public loc_5550c0
public loc_5550ce
public loc_5550e0
public loc_555159
public loc_555160
public loc_55516c
.text segment byte public use32 'CODE'
_ZN9CRenderer9ScanWorldEv:
mov eax, dword ptr ds:[unk_b76894]
sub esp, 0ECh
test al, 1
jne short loc_554ff7
or eax, 1
mov dword ptr ds:[unk_b76894], eax
loc_554ff7:
test al, 2
jne short loc_555003
or eax, 2
mov dword ptr ds:[unk_b76894], eax
loc_555003:
mov edx, dword ptr ds:[unk_b6f97c]
fld dword ptr [edx + 084h]
mov dword ptr [esp + 028h], 0
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fld st(0)
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
fmul dword ptr [edx + 068h]
push ebx
push ebp
fchs
push esi
fstp dword ptr [esp + 040h]
push edi
xor eax, eax
fld st(0)
mov ecx, 018h
fmul dword ptr [edx + 06Ch]
lea edi, [esp + 074h]
fstp dword ptr [esp + 048h]
fst dword ptr [esp + 04Ch]
fld st(0)
fmul dword ptr [edx + 068h]
fstp dword ptr [esp + 050h]
fld st(0)
fmul dword ptr [edx + 06Ch]
fstp dword ptr [esp + 054h]
fst dword ptr [esp + 058h]
fld st(0)
fmul dword ptr [edx + 068h]
fstp dword ptr [esp + 05Ch]
fld st(0)
fmul dword ptr [edx + 06Ch]
fchs
fstp dword ptr [esp + 060h]
fst dword ptr [esp + 064h]
fld st(0)
fmul dword ptr [edx + 068h]
fchs
fstp dword ptr [esp + 068h]
fld st(0)
fmul dword ptr [edx + 06Ch]
fchs
fstp dword ptr [esp + 06Ch]
fstp dword ptr [esp + 070h]
rep stosd
mov ebx, dword ptr [edx + 4]
add ebx, 010h
mov dword ptr ds:[a1], eax
call near ptr _ZN18CVisibilityPlugins19InitAlphaEntityListEv
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_5550c0
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_5550ce
loc_5550c0:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_5550ce:
mov ecx, dword ptr ds:[unk_b6f03c]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_5550e0
mov eax, offset unk_b6f02c
loc_5550e0:
fld dword ptr [eax]
fsub dword ptr ds:[unk_b76888]
fld dword ptr [eax + 4]
fsub dword ptr ds:[unk_b7688c]
fld dword ptr [eax + 8]
fsub dword ptr ds:[unk_b76890]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_8599d0]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_555159
fld dword ptr ds:[unk_b6f9b4]
mov byte ptr ds:[unk_b745c8], 1
fmul dword ptr ds:[unk_b76884]
fld dword ptr ds:[unk_b6f9ac]
fmul dword ptr ds:[unk_b7687c]
faddp st(1), st(0)
fld dword ptr ds:[unk_b6f9b0]
fmul dword ptr ds:[unk_b76880]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_863e18]
fnstsw ax
test ah, 041h
je short loc_555160
loc_555159:
mov byte ptr ds:[unk_b745c8], 0
loc_555160:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_55516c
mov eax, offset unk_b6f02c
loc_55516c:
fld dword ptr [esp + 044h]
mov ecx, dword ptr [eax]
fmul dword ptr ds:[unk_858fd8]
mov dword ptr ds:[unk_b76888], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr ds:[unk_b6f9ac]
fstp dword ptr [esp + 014h]
mov dword ptr ds:[unk_b7688c], edx
fld dword ptr [esp + 048h]
mov eax, dword ptr [eax + 8]
fmul dword ptr ds:[unk_858fd8]
mov edx, dword ptr ds:[unk_b6f9b0]
mov dword ptr ds:[unk_b76890], eax
mov eax, dword ptr ds:[unk_b6f9b4]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 04Ch]
mov dword ptr ds:[unk_b76884], eax
fmul dword ptr ds:[unk_858fd8]
mov dword ptr ds:[unk_b7687c], ecx
mov dword ptr ds:[unk_b76880], edx
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 010h]
fld st(0)
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 020h]
mov eax, dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
mov dword ptr [esp + 08Ch], eax
fmul st(0), st(1)
mov dword ptr [esp + 074h], eax
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 024h]
fmul st(0), st(1)
mov dword ptr [esp + 078h], ecx
mov dword ptr [esp + 090h], ecx
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
fstp st(0)
mov dword ptr [esp + 07Ch], edx
fld dword ptr [esp + 050h]
mov dword ptr [esp + 094h], edx
fmul dword ptr ds:[unk_858fd8]
fld dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858fd8]
fld dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858fd8]
fstp dword ptr [esp + 034h]
fld st(2)
fstp dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 014h]
mov esi, dword ptr [esp + 014h]
mov dword ptr [esp + 080h], esi
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 098h], esi
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 034h]
mov edi, dword ptr [esp + 018h]
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 084h], edi
mov dword ptr [esp + 09Ch], edi
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
mov ebp, dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858cc4]
mov dword ptr [esp + 088h], ebp
mov dword ptr [esp + 0A0h], ebp
fstp dword ptr [esp + 08Ch]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 098h]
fld dword ptr [esp + 090h]
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 090h]
fld dword ptr [esp + 09Ch]
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 09Ch]
fld dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858fd8]
fld dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858fd8]
fld dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858fd8]
fstp dword ptr [esp + 034h]
fld st(2)
fstp dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 0BCh], eax
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 0A4h], eax
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 018h]
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 0C0h], ecx
mov dword ptr [esp + 0A8h], ecx
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 068h]
mov edx, dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858fd8]
mov dword ptr [esp + 0ACh], edx
fld dword ptr [esp + 06Ch]
mov dword ptr [esp + 0C4h], edx
fmul dword ptr ds:[unk_858fd8]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 070h]
fmul dword ptr ds:[unk_858fd8]
fstp dword ptr [esp + 034h]
fxch st(1)
fstp dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 020h]
mov esi, dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
mov dword ptr [esp + 0C8h], esi
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 0B0h], esi
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 034h]
mov edi, dword ptr [esp + 024h]
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 0CCh], edi
mov dword ptr [esp + 0B4h], edi
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858cc4]
mov dword ptr [esp + 0B8h], ebp
mov dword ptr [esp + 0D0h], ebp
fstp dword ptr [esp + 0BCh]
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 0C8h]
fld dword ptr [esp + 0C0h]
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 0C0h]
fld dword ptr [esp + 0CCh]
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 0CCh]
push ebx
push 0Dh
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 044h]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858b38]
push offset _ZN9CRenderer14ScanSectorListEii
lea eax, [esp + 0E8h]
push 5
fadd dword ptr ds:[unk_858b34]
push eax
mov byte ptr ds:[_ZN9CRenderer17m_loadingPriorityE], 0
fstp dword ptr [esp + 0F0h]
fld dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 0F4h]
fld dword ptr [esp + 090h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 0F8h]
fld dword ptr [esp + 094h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 0FCh]
fld dword ptr [esp + 09Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 0100h]
fld dword ptr [esp + 0A0h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 0104h]
fld dword ptr [esp + 0C0h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 0108h]
fld dword ptr [esp + 0C4h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 010Ch]
fld dword ptr [esp + 0CCh]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 0110h]
fld dword ptr [esp + 0D0h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 0114h]
call near ptr _ZN10CWorldScan9ScanWorldEP5RwV2diPFviiE
fld dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858b4c]
fadd dword ptr ds:[unk_858b48]
fstp dword ptr [esp + 0F0h]
fld dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858b4c]
fadd dword ptr ds:[unk_858b48]
push offset _ZN9CRenderer19ScanBigBuildingListEii
lea ecx, [esp + 0F4h]
fstp dword ptr [esp + 0F8h]
fld dword ptr [esp + 064h]
push 5
fmul dword ptr ds:[unk_858b4c]
push ecx
fadd dword ptr ds:[unk_858b48]
fstp dword ptr [esp + 0104h]
fld dword ptr [esp + 070h]
fmul dword ptr ds:[unk_858b4c]
fadd dword ptr ds:[unk_858b48]
fstp dword ptr [esp + 0108h]
fld dword ptr [esp + 078h]
fmul dword ptr ds:[unk_858b4c]
fadd dword ptr ds:[unk_858b48]
fstp dword ptr [esp + 010Ch]
fld dword ptr [esp + 07Ch]
fmul dword ptr ds:[unk_858b4c]
fadd dword ptr ds:[unk_858b48]
fstp dword ptr [esp + 0110h]
fld dword ptr [esp + 084h]
fmul dword ptr ds:[unk_858b4c]
fadd dword ptr ds:[unk_858b48]
fstp dword ptr [esp + 0114h]
fld dword ptr [esp + 088h]
fmul dword ptr ds:[unk_858b4c]
fadd dword ptr ds:[unk_858b48]
fstp dword ptr [esp + 0118h]
fld dword ptr [esp + 090h]
fmul dword ptr ds:[unk_858b4c]
fadd dword ptr ds:[unk_858b48]
fstp dword ptr [esp + 011Ch]
fld dword ptr [esp + 094h]
fmul dword ptr ds:[unk_858b4c]
fadd dword ptr ds:[unk_858b48]
fstp dword ptr [esp + 0120h]
call near ptr _ZN10CWorldScan9ScanWorldEP5RwV2diPFviiE
add esp, 028h
pop edi
pop esi
pop ebp
pop ebx
add esp, 0ECh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
