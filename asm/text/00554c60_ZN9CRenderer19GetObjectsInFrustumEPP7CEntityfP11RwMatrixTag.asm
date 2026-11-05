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
extern _ZN9CRenderer25ScanSectorList_ListModelsEii:near
extern _ZN9CRenderer32ScanSectorList_ListModelsVisibleEii:near
extern fZero:byte
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f97c:byte
extern unk_b76854:byte
extern unk_b76874:byte
extern unk_b76878:byte
public _ZN9CRenderer19GetObjectsInFrustumEPP7CEntityfP11RwMatrixTag
public loc_554d38
public loc_554d4c
public loc_554d5f
public loc_554d61
public loc_554d6f
public loc_554d74
public loc_554dd7
public loc_554e83
public loc_554e8f
.text segment byte public use32 'CODE'
_ZN9CRenderer19GetObjectsInFrustumEPP7CEntityfP11RwMatrixTag:
sub esp, 0BCh
mov edx, dword ptr ds:[unk_b6f97c]
fld dword ptr [esp + 0C4h]
mov eax, dword ptr [esp + 0C4h]
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
fmul dword ptr [edx + 068h]
mov ecx, eax
push esi
fchs
push edi
fstp dword ptr [esp + 034h]
lea edi, [esp + 064h]
fld dword ptr [esp + 0CCh]
fmul dword ptr [edx + 06Ch]
mov dword ptr [esp + 03Ch], eax
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 0CCh]
fmul dword ptr [edx + 068h]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 0CCh]
fmul dword ptr [edx + 06Ch]
mov dword ptr [esp + 048h], ecx
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 0CCh]
fmul dword ptr [edx + 068h]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 0CCh]
fmul dword ptr [edx + 06Ch]
mov dword ptr [esp + 054h], eax
xor eax, eax
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
fchs
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 0CCh]
fmul dword ptr [edx + 068h]
fchs
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 0CCh]
fmul dword ptr [edx + 06Ch]
mov dword ptr [esp + 060h], ecx
mov ecx, 018h
fchs
fstp dword ptr [esp + 05Ch]
rep stosd
jae short loc_554d38
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_554d4c
loc_554d38:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov edx, dword ptr ds:[unk_b6f97c]
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_554d4c:
mov edi, dword ptr [esp + 0D0h]
test edi, edi
jne short loc_554d5f
mov edx, dword ptr [edx + 4]
add edx, 010h
jmp short loc_554d61
loc_554d5f:
mov edx, edi
loc_554d61:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_554d6f
add eax, 030h
jmp short loc_554d74
loc_554d6f:
mov eax, offset unk_b6f02c
loc_554d74:
mov ecx, dword ptr [eax]
mov dword ptr ds:[_ZN9CRenderer20ms_vecCameraPositionE], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr ds:[unk_b76874], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr ds:[unk_b76878], eax
mov dword ptr ds:[_ZN9CRenderer16ms_fFarClipPlaneE], 043960000h
fld dword ptr [edx + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_554dd7
mov ecx, dword ptr [esp + 058h]
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [esp + 034h], ecx
mov ecx, dword ptr [esp + 060h]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [esp + 03Ch], ecx
mov ecx, dword ptr [esp + 050h]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [esp + 054h]
mov dword ptr [esp + 044h], ecx
mov dword ptr [esp + 048h], eax
loc_554dd7:
push edx
push 0Dh
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 034h]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b38]
mov esi, dword ptr [esp + 0D8h]
add esp, 010h
test edi, edi
fadd dword ptr ds:[unk_858b34]
mov dword ptr ds:[unk_b76854], esi
fstp dword ptr [esp + 8]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 01Ch]
je short loc_554e83
push offset _ZN9CRenderer25ScanSectorList_ListModelsEii
push 3
lea eax, [esp + 010h]
push eax
jmp short loc_554e8f
loc_554e83:
push offset _ZN9CRenderer32ScanSectorList_ListModelsVisibleEii
push 3
lea ecx, [esp + 010h]
push ecx
loc_554e8f:
call near ptr _ZN10CWorldScan9ScanWorldEP5RwV2diPFviiE
mov eax, dword ptr ds:[unk_b76854]
add esp, 0Ch
sub eax, esi
pop edi
sar eax, 2
pop esi
add esp, 0BCh
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
