.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z14GetFirstObjectP7RwFrame:near
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z24GetCurrentAtomicObjectCBP8RwObjectPv:near
extern _ZN10FxSystem_c12SetConstTimeEhf:near
extern _ZN10FxSystem_c13GetPlayStatusEv:near
extern _ZN10FxSystem_c16CopyParentMatrixEv:near
extern _ZN10FxSystem_c17SetLocalParticlesEh:near
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN10FxSystem_c4StopEv:near
extern _ZN10FxSystem_c9SetMatrixEP11RwMatrixTag:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern _ZN5CDoor7ProcessEP8CVehicleR7CVectorS3_S3_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
extern _ZN7CMatrix9SetRotateEfff:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CVehicle14DoBoatSplashesEf:near
extern _ZN8CVehicle20SetComponentRotationEP7RwFrameifb:near
extern _ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici:near
extern _ZN8CVehicle9PreRenderEv:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern __ftol2:near
extern _eh_handler_6f1180:near
extern _twoPi:byte
extern aBoat_prop:byte
extern fOne:byte
extern g_fxMan:byte
extern sniperZoomValue:byte
extern unk_858b38:byte
extern unk_8722d8:byte
extern unk_96914b:byte
public _ZN5CBoat9PreRenderEv
public loc_6f1245
public loc_6f12a0
public loc_6f12c0
public loc_6f131b
public loc_6f1388
public loc_6f13a4
public loc_6f1487
public loc_6f149d
public loc_6f14e4
public loc_6f14fc
public loc_6f15a5
public loc_6f15b4
public loc_6f15b6
public loc_6f1645
public loc_6f1650
public loc_6f1672
public loc_6f1684
public loc_6f16e3
public loc_6f16e7
public loc_6f16f6
.text segment byte public use32 'CODE'
_ZN5CBoat9PreRenderEv:
push -1
push offset _eh_handler_6f1180
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 07Ch
push ebx
push ebp
push esi
push edi
mov esi, ecx
call near ptr _ZN8CVehicle9PreRenderEv
xor ebx, ebx
mov dword ptr [esi + 012Ch], 03F000000h
mov dword ptr [esp + 084h], ebx
mov dword ptr [esp + 088h], ebx
fld dword ptr [esi + 0494h]
mov eax, dword ptr [esi + 05BCh]
fchs
push 1
push ecx
fstp dword ptr [esp]
push 2
push eax
mov ecx, esi
mov dword ptr [esp + 0A4h], ebx
mov dword ptr [esp + 020h], ebx
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
fld dword ptr [esi + 0494h]
push 1
fchs
push ecx
mov ecx, dword ptr [esi + 05C8h]
fstp dword ptr [esp]
push 2
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
fld dword ptr [esi + 0494h]
mov edx, dword ptr [esi + 05CCh]
fchs
push 1
push ecx
fstp dword ptr [esp]
push 2
push edx
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
fld dword ptr [esi + 05A4h]
fmul dword ptr ds:[unk_8722d8]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6f1245
fstp st(0)
fld dword ptr ds:[fOne]
loc_6f1245:
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 018h], eax
fmul dword ptr [esi + 05A4h]
mov ebp, 8
mov edi, 9
mov dword ptr [esp + 014h], 03F800000h
fadd dword ptr [esi + 05A8h]
fst dword ptr [esi + 05A8h]
fcomp dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
jne short loc_6f12c0
fld dword ptr [esi + 05A8h]
jmp short loc_6f12a0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6f12a0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
je short loc_6f12a0
fstp dword ptr [esi + 05A8h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6f12c0:
mov eax, dword ptr [esi + ebp*4 + 05B0h]
cmp eax, ebx
je short loc_6f131b
fld dword ptr [esp + 014h]
push 1
fmul dword ptr [esi + 05A8h]
push ecx
mov ecx, esi
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp]
push 1
push eax
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
lea eax, [esp + 010h]
push eax
mov dword ptr [esp + 014h], ebx
mov ecx, dword ptr [esi + ebp*4 + 05B0h]
push offset _Z24GetCurrentAtomicObjectCBP8RwObjectPv
push ecx
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov eax, dword ptr [esp + 01Ch]
add esp, 0Ch
cmp eax, ebx
je short loc_6f131b
mov edx, dword ptr [esp + 018h]
push edx
push eax
call near ptr _ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici
add esp, 8
loc_6f131b:
mov eax, dword ptr [esi + edi*4 + 05B0h]
cmp eax, ebx
je short loc_6f1388
fld dword ptr [esp + 014h]
push 1
fmul dword ptr [esi + 05A8h]
push ecx
mov ecx, esi
fchs
fstp dword ptr [esp]
push 1
push eax
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
lea eax, [esp + 010h]
push eax
mov dword ptr [esp + 014h], ebx
mov ecx, dword ptr [esi + edi*4 + 05B0h]
push offset _Z24GetCurrentAtomicObjectCBP8RwObjectPv
push ecx
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov ecx, dword ptr [esp + 01Ch]
add esp, 0Ch
cmp ecx, ebx
je short loc_6f1388
mov edx, dword ptr [esp + 018h]
mov eax, 096h
sub eax, edx
mov edx, 0
sets dl
dec edx
and eax, edx
push eax
push ecx
call near ptr _ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici
add esp, 8
loc_6f1388:
cmp ebp, 8
jne short loc_6f13a4
mov ebp, 0Ah
mov edi, 0Bh
mov dword ptr [esp + 014h], 0BF800000h
jmp near ptr loc_6f12c0
loc_6f13a4:
cmp word ptr [esi + 022h], 01E4h
jne near ptr loc_6f1487
mov eax, dword ptr [esi + 05C0h]
cmp eax, ebx
je near ptr loc_6f1487
push ebx
add eax, 010h
push eax
lea ecx, [esp + 04Ch]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov ecx, dword ptr [esp + 078h]
mov eax, dword ptr [esp + 074h]
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [esp + 030h], ecx
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esi + 014h]
push ecx
mov dword ptr [esp + 038h], edx
push eax
lea edx, [esp + 040h]
push edx
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
add esp, 0Ch
lea eax, [esp + 038h]
push eax
lea ecx, [esi + 061Ch]
push ecx
lea edx, [esi + 0610h]
push edx
push esi
lea ecx, [esi + 05E0h]
call near ptr _ZN5CDoor7ProcessEP8CVehicleR7CVectorS3_S3_
fld dword ptr [esi + 05ECh]
movzx eax, byte ptr [esi + 05EAh]
fstp dword ptr [esp + eax*4 + 020h]
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
push ecx
push edx
push eax
lea ecx, [esp + 050h]
call near ptr _ZN7CMatrix9SetRotateEfff
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 02Ch]
lea ecx, [esp + 044h]
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 078h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 078h]
fld dword ptr [esp + 07Ch]
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 07Ch]
call near ptr _ZNK7CMatrix8UpdateRWEv
loc_6f1487:
mov ax, word ptr [esi + 022h]
cmp ax, 01AEh
je short loc_6f149d
cmp ax, 01C5h
je short loc_6f149d
cmp ax, 01C6h
jne short loc_6f14fc
loc_6f149d:
mov eax, dword ptr [esi + 05B4h]
cmp eax, ebx
je short loc_6f14e4
mov ecx, dword ptr [esi + 05A0h]
push 1
push ecx
push 2
push eax
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
mov al, byte ptr ds:[unk_96914b]
test al, al
je short loc_6f14e4
mov edx, dword ptr [esi + 05B4h]
push edx
call near ptr _Z14GetFirstObjectP7RwFrame
mov edi, eax
mov eax, dword ptr [esi + 05B4h]
push eax
call near ptr _Z14GetFirstObjectP7RwFrame
push eax
call dword ptr [edi + 048h]
add esp, 0Ch
loc_6f14e4:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr [esi + 05A0h]
fstp dword ptr [esi + 05A0h]
loc_6f14fc:
fld dword ptr [esi + 04Ch]
lea ecx, [esi + 0610h]
fadd dword ptr [esi + 064h]
lea ebp, [esi + 0628h]
fld dword ptr [esi + 048h]
lea ebx, [esi + 05D0h]
fadd dword ptr [esi + 060h]
mov dword ptr [esp + 014h], 2
fld dword ptr [esi + 05Ch]
fadd dword ptr [esi + 044h]
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx], edx
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 8], edx
fld dword ptr [esi + 058h]
fadd dword ptr [esi + 070h]
lea eax, [esi + 061Ch]
fld dword ptr [esi + 054h]
fadd dword ptr [esi + 06Ch]
fld dword ptr [esi + 050h]
fadd dword ptr [esi + 068h]
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax], ecx
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 8], ecx
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fsqrt
fstp dword ptr [esp + 01Ch]
loc_6f15a5:
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_6f15b4
mov edi, dword ptr [eax + 4]
add edi, 010h
jmp short loc_6f15b6
loc_6f15b4:
xor edi, edi
loc_6f15b6:
mov ecx, dword ptr [ebp]
test ecx, ecx
jne near ptr loc_6f1650
test edi, edi
je near ptr loc_6f1645
mov eax, dword ptr [ebx]
test eax, eax
je short loc_6f1645
push eax
mov dword ptr [esp + 03Ch], ecx
mov dword ptr [esp + 040h], ecx
mov dword ptr [esp + 044h], ecx
call near ptr _Z13RwFrameGetLTMP7RwFrame
add eax, 030h
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esp + 024h]
push edi
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 030h], edx
mov dword ptr [edi + 030h], eax
mov dword ptr [edi + 034h], ecx
mov dword ptr [edi + 038h], edx
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
add esp, 8
push 0
push edi
lea eax, [esp + 040h]
push eax
push offset aBoat_prop
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
test eax, eax
mov dword ptr [ebp], eax
je short loc_6f1645
mov ecx, eax
call near ptr _ZN10FxSystem_c4PlayEv
mov ecx, dword ptr [ebp]
push 1
call near ptr _ZN10FxSystem_c17SetLocalParticlesEh
mov ecx, dword ptr [ebp]
call near ptr _ZN10FxSystem_c16CopyParentMatrixEv
loc_6f1645:
mov ecx, dword ptr [ebp]
test ecx, ecx
je near ptr loc_6f16f6
loc_6f1650:
mov eax, dword ptr [esi + 040h]
test ah, 1
jne short loc_6f1672
call near ptr _ZN10FxSystem_c13GetPlayStatusEv
test eax, eax
jne near ptr loc_6f16f6
mov ecx, dword ptr [ebp]
call near ptr _ZN10FxSystem_c4StopEv
jmp near ptr loc_6f16f6
loc_6f1672:
call near ptr _ZN10FxSystem_c13GetPlayStatusEv
cmp eax, 1
jne short loc_6f1684
mov ecx, dword ptr [ebp]
call near ptr _ZN10FxSystem_c4PlayEv
loc_6f1684:
mov ecx, dword ptr [ebx]
push ecx
call near ptr _Z13RwFrameGetLTMP7RwFrame
add eax, 030h
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esp + 024h]
push edi
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 030h], edx
mov dword ptr [edi + 030h], eax
mov dword ptr [edi + 034h], ecx
mov dword ptr [edi + 038h], edx
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
mov ecx, dword ptr [ebp]
add esp, 8
push edi
call near ptr _ZN10FxSystem_c9SetMatrixEP11RwMatrixTag
fld dword ptr [esp + 01Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6f16e3
fstp st(0)
mov dword ptr [esp + 018h], 03F800000h
jmp short loc_6f16e7
loc_6f16e3:
fstp dword ptr [esp + 018h]
loc_6f16e7:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [ebp]
push eax
push 1
call near ptr _ZN10FxSystem_c12SetConstTimeEhf
loc_6f16f6:
mov eax, dword ptr [esp + 014h]
add ebx, 8
add ebp, 4
dec eax
mov dword ptr [esp + 014h], eax
jne near ptr loc_6f15a5
fld dword ptr [esi + 0638h]
push ecx
fld dword ptr [esi + 0634h]
mov ecx, esi
fld dword ptr [esi + 0630h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fsqrt
fstp dword ptr [esp]
call near ptr _ZN8CVehicle14DoBoatSplashesEf
lea ecx, [esp + 044h]
mov dword ptr [esp + 094h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 08Ch]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 088h
ret
db 090h,090h,090h
.text ends
end
