.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _ZN10CWorldScan9ScanWorldEP5RwV2diPFviiE:near
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN9CRenderer16ms_fFarClipPlaneE:byte
extern _ZN9CRenderer20ms_vecCameraPositionE:byte
extern _ZN9CRenderer28ScanSectorList_RequestModelsEii:near
extern fOne:byte
extern fZero:byte
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858fd8:byte
extern unk_b6f97c:byte
extern unk_b745c4:byte
extern unk_b76874:byte
extern unk_b76878:byte
public _ZN9CRenderer23RequestObjectsInFrustumEP11RwMatrixTagi
public loc_555a27
public loc_555a3b
public loc_555a4c
public loc_555b18
public loc_555b9a
.text segment byte public use32 'CODE'
_ZN9CRenderer23RequestObjectsInFrustumEP11RwMatrixTagi:
sub esp, 0D8h
mov edx, dword ptr ds:[unk_b6f97c]
fld dword ptr [edx + 084h]
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
fmul dword ptr [edx + 068h]
mov ecx, eax
push edi
lea edi, [esp + 05Ch]
fchs
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 4]
fmul dword ptr [edx + 06Ch]
mov dword ptr [esp + 034h], eax
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 4]
fmul dword ptr [edx + 068h]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 4]
fmul dword ptr [edx + 06Ch]
mov dword ptr [esp + 040h], ecx
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 4]
fmul dword ptr [edx + 068h]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 4]
fmul dword ptr [edx + 06Ch]
mov dword ptr [esp + 04Ch], eax
xor eax, eax
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
fchs
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 4]
fmul dword ptr [edx + 068h]
fchs
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 4]
fmul dword ptr [edx + 06Ch]
mov dword ptr [esp + 058h], ecx
mov ecx, 018h
fchs
fstp dword ptr [esp + 054h]
rep stosd
pop edi
jae short loc_555a27
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_555a3b
loc_555a27:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov edx, dword ptr ds:[unk_b6f97c]
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_555a3b:
mov ecx, dword ptr [esp + 0DCh]
test ecx, ecx
jne short loc_555a4c
mov ecx, dword ptr [edx + 4]
add ecx, 010h
loc_555a4c:
lea edx, [ecx + 030h]
mov eax, dword ptr [edx]
mov dword ptr ds:[_ZN9CRenderer20ms_vecCameraPositionE], eax
mov eax, dword ptr [edx + 4]
mov dword ptr ds:[unk_b76874], eax
mov edx, dword ptr [edx + 8]
mov eax, dword ptr [esp + 0E0h]
mov dword ptr ds:[unk_b76878], edx
mov dword ptr ds:[_ZN9CRenderer16ms_fFarClipPlaneE], 043960000h
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[fZero]
mov dword ptr ds:[unk_b745c4], eax
fnstsw ax
test ah, 041h
jp near ptr loc_555b18
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858fd8]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858fd8]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858fd8]
fstp dword ptr [esp + 018h]
fld dword ptr ds:[fOne]
db 0D8h,074h,024h,00h ; fdiv dword ptr [esp]
fld st(0)
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fstp dword ptr [esp + 4]
mov edx, dword ptr [esp + 4]
fld dword ptr [esp + 014h]
mov dword ptr [esp + 058h], edx
fmul st(0), st(1)
fstp dword ptr [esp + 8]
fld dword ptr [esp + 018h]
mov eax, dword ptr [esp + 8]
fmul st(0), st(1)
fstp dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
fstp st(0)
fld dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858fd8]
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858fd8]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 03Ch]
jmp near ptr loc_555b9a
loc_555b18:
fld dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858fd8]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858fd8]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858fd8]
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[fOne]
db 0D8h,074h,024h,00h ; fdiv dword ptr [esp]
fld st(0)
fld dword ptr [esp + 4]
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
fld dword ptr [esp + 8]
mov dword ptr [esp + 058h], edx
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
fstp st(0)
fld dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858fd8]
fld dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858fd8]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 048h]
loc_555b9a:
fmul dword ptr ds:[unk_858fd8]
push ecx
mov dword ptr [esp + 064h], edx
mov dword ptr [esp + 060h], eax
fstp dword ptr [esp + 01Ch]
fxch st(1)
push 0Dh
fstp dword ptr [esp + 8]
lea ecx, [esp + 024h]
fmul dword ptr [esp + 8]
push ecx
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
mov dword ptr [esp + 070h], eax
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 024h]
mov edx, dword ptr [esp + 014h]
fmul dword ptr [esp + 0Ch]
mov dword ptr [esp + 074h], edx
lea edx, [esp + 028h]
push edx
fstp dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 07Ch], eax
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b38]
push offset _ZN9CRenderer28ScanSectorList_RequestModelsEii
lea eax, [esp + 0CCh]
push 3
fadd dword ptr ds:[unk_858b34]
push eax
fstp dword ptr [esp + 0D4h]
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 0D8h]
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 0DCh]
fld dword ptr [esp + 078h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 0E0h]
fld dword ptr [esp + 080h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 0E4h]
fld dword ptr [esp + 084h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 0E8h]
call near ptr _ZN10CWorldScan9ScanWorldEP5RwV2diPFviiE
add esp, 0F4h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
