.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN10Interior_c10AddPickupsEv:near
extern _ZN10Interior_c10CalcMatrixEP5RwV3d:near
extern _ZN10Interior_c10ResetTilesEv:near
extern _ZN10Interior_c11CalcExitPtsEv:near
extern _ZN10Interior_c11FurnishShopEi:near
extern _ZN10Interior_c13FurnishLoungeEv:near
extern _ZN10Interior_c13FurnishOfficeEv:near
extern _ZN10Interior_c14FurnishBedroomEv:near
extern _ZN10Interior_c14FurnishKitchenEv:near
extern _ZN15InteriorGroup_c9GetEntityEv:near
extern _ZN17InteriorManager_c28HasInteriorHadStealDataSetupEP10Interior_c:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern __ftol2:near
extern _eh_handler_593bf0:near
extern _srand:near
extern g_interiorMan:byte
extern unk_bb3914:byte
extern unk_bb3918:byte
extern unk_bb3dac:byte
public _ZN10Interior_c4InitEP5RwV3d
public loc_593c41
public loc_593cbd
public loc_593cdb
public loc_593ce4
public loc_593d07
public loc_593d15
public loc_593d23
public loc_593d31
public loc_593d3d
public loc_593d6d
public loc_593d7a
public loc_593d81
.text segment byte public use32 'CODE'
_ZN10Interior_c4InitEP5RwV3d:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_593bf0
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 048h
push esi
push edi
push eax
mov esi, ecx
call near ptr _ZN10Interior_c10CalcMatrixEP5RwV3d
mov ecx, esi
call near ptr _ZN10Interior_c10ResetTilesEv
mov ecx, dword ptr [esi + 0Ch]
call near ptr _ZN15InteriorGroup_c9GetEntityEv
mov edi, eax
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_593c41
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_593c41:
mov edi, dword ptr [edi + 014h]
push ebp
push edi
lea ecx, [esp + 010h]
call near ptr _ZN7CMatrixC2ERKS_
mov ebp, dword ptr [esi + 014h]
cmp byte ptr [ebp], 063h
mov dword ptr [esp + 05Ch], 0
je near ptr loc_593ce4
push ebx
mov ebx, dword ptr ds:[unk_bb3dac]
test ebx, ebx
je short loc_593cbd
fld dword ptr [ebx + 018h]
call near ptr __ftol2
fld dword ptr [ebx + 014h]
mov edi, eax
call near ptr __ftol2
fld dword ptr [ebx + 8]
imul edi, eax
call near ptr __ftol2
imul edi, eax
fld dword ptr [esp + 048h]
call near ptr __ftol2
mov ebx, eax
fld dword ptr [esp + 044h]
call near ptr __ftol2
imul ebx, eax
fld dword ptr [esp + 040h]
call near ptr __ftol2
imul ebx, eax
movzx edx, byte ptr [ebp + 01Eh]
add edi, ebx
add edi, edx
push edi
jmp short loc_593cdb
loc_593cbd:
fld dword ptr [esp + 048h]
movzx eax, byte ptr [ebp + 01Eh]
fmul dword ptr [esp + 044h]
mov dword ptr [esp + 068h], eax
fmul dword ptr [esp + 040h]
fiadd dword ptr [esp + 068h]
call near ptr __ftol2
push eax
loc_593cdb:
call near ptr _srand
add esp, 4
pop ebx
loc_593ce4:
mov ecx, dword ptr [esi + 014h]
mov byte ptr [esi + 040Ch], 0
mov byte ptr [esi + 040Dh], 0
movzx eax, byte ptr [ecx]
test eax, eax
pop ebp
jne short loc_593d07
push eax
mov ecx, esi
call near ptr _ZN10Interior_c11FurnishShopEi
jmp short loc_593d3d
loc_593d07:
cmp eax, 1
jne short loc_593d15
mov ecx, esi
call near ptr _ZN10Interior_c13FurnishOfficeEv
jmp short loc_593d3d
loc_593d15:
cmp eax, 2
jne short loc_593d23
mov ecx, esi
call near ptr _ZN10Interior_c13FurnishLoungeEv
jmp short loc_593d3d
loc_593d23:
cmp eax, 3
jne short loc_593d31
mov ecx, esi
call near ptr _ZN10Interior_c14FurnishBedroomEv
jmp short loc_593d3d
loc_593d31:
cmp eax, 4
jne short loc_593d3d
mov ecx, esi
call near ptr _ZN10Interior_c14FurnishKitchenEv
loc_593d3d:
mov ecx, esi
call near ptr _ZN10Interior_c11CalcExitPtsEv
push esi
mov ecx, offset g_interiorMan
call near ptr _ZN17InteriorManager_c28HasInteriorHadStealDataSetupEP10Interior_c
test al, al
jne short loc_593d6d
mov eax, dword ptr ds:[unk_bb3914]
cmp eax, 040h
jge short loc_593d6d
mov edx, dword ptr [esi + 8]
mov dword ptr [eax*4 + unk_bb3918], edx
inc dword ptr ds:[unk_bb3914]
loc_593d6d:
mov eax, dword ptr [esi + 014h]
mov al, byte ptr [eax]
cmp al, 2
je short loc_593d7a
cmp al, 3
jne short loc_593d81
loc_593d7a:
mov ecx, esi
call near ptr _ZN10Interior_c10AddPickupsEv
loc_593d81:
lea ecx, [esp + 8]
mov dword ptr [esp + 058h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 050h]
pop edi
mov eax, 1
pop esi
mov dword ptr fs:[0], ecx
add esp, 054h
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
