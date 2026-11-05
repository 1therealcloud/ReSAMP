.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic8PassTimeEj:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN10CStreaming9LoadSceneERK7CVector:near
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CTrain13aStationCoorsE:byte
extern _ZN6CTrain34FindNextStationPositionInDirectionEbfPfPi:near
extern _ZN9CTheZones20GetLevelFromPositionEPK7CVector:near
extern __ftol2:near
extern fOne:byte
extern g_blendDistInv_:byte
extern g_blendDist_:byte
extern unk_858f84:byte
public _ZN6CTrain24SkipToNextAllowedStationEPS_
public loc_6f7310
public loc_6f7322
public loc_6f7330
public loc_6f73be
public loc_6f73ce
public loc_6f73fa
public loc_6f73fd
.text segment byte public use32 'CODE'
_ZN6CTrain24SkipToNextAllowedStationEPS_:
sub esp, 8
push esi
mov esi, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 05D0h]
test ecx, ecx
lea eax, [esi + 05D0h]
push edi
je short loc_6f7322
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6f7310:
mov esi, dword ptr [eax]
mov ecx, dword ptr [esi + 05D0h]
test ecx, ecx
lea eax, [esi + 05D0h]
jne short loc_6f7310
loc_6f7322:
mov eax, dword ptr [esi + 05A8h]
mov dword ptr [esp + 014h], eax
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6f7330:
mov eax, dword ptr [esp + 014h]
lea ecx, [esp + 8]
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 05B8h]
shr cl, 6
lea edx, [esp + 018h]
push edx
push eax
and ecx, 0FFFFFF01h
push ecx
call near ptr _ZN6CTrain34FindNextStationPositionInDirectionEbfPfPi
mov edi, dword ptr [esp + 018h]
lea edx, [edi + edi*2]
lea eax, [edx*4 + _ZN6CTrain13aStationCoorsE]
push eax
call near ptr _ZN9CTheZones20GetLevelFromPositionEPK7CVector
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
push 0B5h
fstp dword ptr [esp + 024h]
call near ptr _ZN6CStats12GetStatValueEt
fadd dword ptr ds:[fOne]
add esp, 018h
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 1
jne short loc_6f7330
mov al, byte ptr [esi + 05B8h]
fld dword ptr [esp + 014h]
test al, 040h
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi + 05A8h], ecx
je short loc_6f73be
fsub dword ptr ds:[g_blendDist_]
mov dword ptr [esi + 05A4h], 03DCCCCCDh
jmp short loc_6f73ce
loc_6f73be:
fadd dword ptr ds:[g_blendDist_]
mov dword ptr [esi + 05A4h], 0BDCCCCCDh
loc_6f73ce:
lea eax, [edi + edi*2]
fstp dword ptr [esi + 05A8h]
lea edi, [eax*4 + _ZN6CTrain13aStationCoorsE]
push edi
call near ptr _ZN10CStreaming9LoadSceneERK7CVector
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov eax, dword ptr [esi + 014h]
add esp, 8
test eax, eax
je short loc_6f73fa
add eax, 030h
jmp short loc_6f73fd
loc_6f73fa:
lea eax, [esi + 4]
loc_6f73fd:
fld dword ptr [edi]
fsub dword ptr [eax]
fld dword ptr [edi + 4]
fsub dword ptr [eax + 4]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
fmul dword ptr ds:[g_blendDistInv_]
fadd dword ptr ds:[unk_858f84]
call near ptr __ftol2
push eax
call near ptr _ZN10CGameLogic8PassTimeEj
add esp, 4
pop edi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
