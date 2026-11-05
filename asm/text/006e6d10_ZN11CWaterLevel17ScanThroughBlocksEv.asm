.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _ZN10CWorldScan9ScanWorldEP5RwV2diPFviiE:near
extern _ZN11CWaterLevel35m_NumBlocksOutsideWorldToBeRenderedE:byte
extern _ZN11CWaterLevel8BlockHitEii:near
extern unk_858b44:byte
extern unk_858f44:byte
extern unk_b6f97c:byte
public _ZN11CWaterLevel17ScanThroughBlocksEv
.text segment byte public use32 'CODE'
_ZN11CWaterLevel17ScanThroughBlocksEv:
sub esp, 064h
mov eax, dword ptr ds:[unk_b6f97c]
mov dword ptr ds:[_ZN11CWaterLevel35m_NumBlocksOutsideWorldToBeRenderedE], 0
fld dword ptr [eax + 084h]
fld st(0)
fmul dword ptr [eax + 068h]
lea ecx, [esp + 028h]
lea edx, [esp + 028h]
fchs
fstp dword ptr [esp + 028h]
fld st(0)
fmul dword ptr [eax + 06Ch]
fstp dword ptr [esp + 02Ch]
fst dword ptr [esp + 030h]
fld st(0)
fmul dword ptr [eax + 068h]
fstp dword ptr [esp + 034h]
fld st(0)
fmul dword ptr [eax + 06Ch]
fstp dword ptr [esp + 038h]
fst dword ptr [esp + 03Ch]
fld st(0)
fmul dword ptr [eax + 068h]
fstp dword ptr [esp + 040h]
fld st(0)
fmul dword ptr [eax + 06Ch]
fchs
fstp dword ptr [esp + 044h]
fst dword ptr [esp + 048h]
fld st(0)
fmul dword ptr [eax + 068h]
fchs
fstp dword ptr [esp + 04Ch]
fld st(0)
fmul dword ptr [eax + 06Ch]
mov dword ptr [esp + 058h], 0
mov dword ptr [esp + 05Ch], 0
mov dword ptr [esp + 060h], 0
fchs
fstp dword ptr [esp + 050h]
fstp dword ptr [esp + 054h]
mov eax, dword ptr [eax + 4]
add eax, 010h
push eax
push 5
push ecx
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858f44]
fadd dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858f44]
fadd dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858f44]
fadd dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858f44]
fadd dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858f44]
fadd dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858f44]
fadd dword ptr ds:[unk_858b44]
push offset _ZN11CWaterLevel8BlockHitEii
lea eax, [esp + 014h]
push 5
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 064h]
push eax
fmul dword ptr ds:[unk_858f44]
fadd dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 06Ch]
fmul dword ptr ds:[unk_858f44]
fadd dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858f44]
fadd dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 078h]
fmul dword ptr ds:[unk_858f44]
fadd dword ptr ds:[unk_858b44]
fstp dword ptr [esp + 040h]
call near ptr _ZN10CWorldScan9ScanWorldEP5RwV2diPFviiE
add esp, 080h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
