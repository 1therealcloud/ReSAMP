.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10FxSystem_c12SetConstTimeEhf:near
extern _ZN10FxSystem_c13GetPlayStatusEv:near
extern _ZN10FxSystem_c17SetLocalParticlesEh:near
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN10FxSystem_c4StopEv:near
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern _ZmlRK7CMatrixRK7CVector:near
extern aNitro:byte
extern fMinusOne:byte
extern g_fxMan:byte
public CAutomobile__createNitroParticles
public loc_6a3c57
public loc_6a3cde
public loc_6a3ced
public loc_6a3cef
public loc_6a3d2d
public loc_6a3d31
public loc_6a3d62
public loc_6a3d76
public loc_6a3d81
public loc_6a3dea
public loc_6a3dee
public loc_6a3e2a
public loc_6a3e4d
.text segment byte public use32 'CODE'
CAutomobile__createNitroParticles:
sub esp, 02Ch
push ebx
push esi
mov esi, ecx
movsx eax, word ptr [esi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 05Ch]
add ecx, 048h
mov edx, dword ptr [ecx]
mov dword ptr [esp + 010h], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esi + 040h]
mov ecx, dword ptr [ecx + 8]
push edi
xor bl, bl
mov edi, 08000000h
db 085h,0C7h ; test edi, eax
mov dword ptr [esp + 01Ch], ecx
mov byte ptr [esp + 0Fh], bl
je short loc_6a3c57
mov eax, dword ptr [esi + 014h]
lea edx, [esp + 014h]
push edx
push eax
lea ecx, [esp + 034h]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 03Ch]
push 0
push 1
lea edx, [esp + 024h]
push edx
mov edx, dword ptr [esp + 044h]
push eax
push ecx
push edx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 024h
test al, al
je short loc_6a3c57
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 1
jne short loc_6a3c57
mov bl, 1
loc_6a3c57:
mov eax, dword ptr [esi + 0384h]
mov ecx, dword ptr [eax + 0CCh]
test ch, 020h
je short loc_6a3cde
mov eax, dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[fMinusOne]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 028h], eax
test dword ptr [esi + 040h], edi
mov dword ptr [esp + 020h], ecx
fstp dword ptr [esp + 020h]
mov dword ptr [esp + 024h], edx
je short loc_6a3cde
mov edx, dword ptr [esi + 014h]
lea ecx, [esp + 020h]
push ecx
push edx
lea eax, [esp + 034h]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 03Ch]
push 0
push 1
lea ecx, [esp + 024h]
push ecx
mov ecx, dword ptr [esp + 044h]
push edx
push eax
push ecx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 024h
test al, al
je short loc_6a3cde
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 1
jne short loc_6a3cde
mov byte ptr [esp + 0Fh], 1
loc_6a3cde:
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_6a3ced
mov edi, dword ptr [eax + 4]
add edi, 010h
jmp short loc_6a3cef
loc_6a3ced:
xor edi, edi
loc_6a3cef:
mov ecx, dword ptr [esi + 0978h]
test ecx, ecx
jne short loc_6a3d31
test bl, bl
jne short loc_6a3d2d
test edi, edi
je short loc_6a3d2d
push 1
push edi
lea edx, [esp + 01Ch]
push edx
push offset aNitro
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
test eax, eax
mov dword ptr [esi + 0978h], eax
je short loc_6a3d81
push 1
mov ecx, eax
call near ptr _ZN10FxSystem_c17SetLocalParticlesEh
jmp short loc_6a3d76
loc_6a3d2d:
test ecx, ecx
je short loc_6a3d81
loc_6a3d31:
fld dword ptr [esp + 03Ch]
push ecx
fabs
fstp dword ptr [esp]
push 1
call near ptr _ZN10FxSystem_c12SetConstTimeEhf
mov ecx, dword ptr [esi + 0978h]
call near ptr _ZN10FxSystem_c13GetPlayStatusEv
test eax, eax
jne short loc_6a3d62
test bl, bl
je short loc_6a3d62
mov ecx, dword ptr [esi + 0978h]
call near ptr _ZN10FxSystem_c4StopEv
jmp short loc_6a3d81
loc_6a3d62:
mov ecx, dword ptr [esi + 0978h]
call near ptr _ZN10FxSystem_c13GetPlayStatusEv
cmp eax, 1
jne short loc_6a3d81
test bl, bl
jne short loc_6a3d81
loc_6a3d76:
mov ecx, dword ptr [esi + 0978h]
call near ptr _ZN10FxSystem_c4PlayEv
loc_6a3d81:
mov eax, dword ptr [esi + 0384h]
mov ecx, dword ptr [eax + 0CCh]
test ch, 020h
je near ptr loc_6a3e4d
mov ecx, dword ptr [esi + 097Ch]
test ecx, ecx
jne short loc_6a3dee
test bl, bl
jne short loc_6a3dea
test edi, edi
je short loc_6a3dea
push 1
push edi
lea ecx, [esp + 028h]
push ecx
push offset aNitro
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
test eax, eax
mov dword ptr [esi + 097Ch], eax
je near ptr loc_6a3e4d
push 1
mov ecx, eax
call near ptr _ZN10FxSystem_c17SetLocalParticlesEh
mov ecx, dword ptr [esi + 097Ch]
call near ptr _ZN10FxSystem_c4PlayEv
pop edi
pop esi
pop ebx
add esp, 02Ch
ret 4
loc_6a3dea:
test ecx, ecx
je short loc_6a3e4d
loc_6a3dee:
fld dword ptr [esp + 03Ch]
push ecx
fabs
fstp dword ptr [esp]
push 1
call near ptr _ZN10FxSystem_c12SetConstTimeEhf
mov ecx, dword ptr [esi + 097Ch]
call near ptr _ZN10FxSystem_c13GetPlayStatusEv
test eax, eax
jne short loc_6a3e2a
mov al, byte ptr [esp + 0Fh]
test al, al
je short loc_6a3e2a
mov ecx, dword ptr [esi + 097Ch]
call near ptr _ZN10FxSystem_c4StopEv
pop edi
pop esi
pop ebx
add esp, 02Ch
ret 4
loc_6a3e2a:
mov ecx, dword ptr [esi + 097Ch]
call near ptr _ZN10FxSystem_c13GetPlayStatusEv
cmp eax, 1
jne short loc_6a3e4d
mov al, byte ptr [esp + 0Fh]
test al, al
jne short loc_6a3e4d
mov ecx, dword ptr [esi + 097Ch]
call near ptr _ZN10FxSystem_c4PlayEv
loc_6a3e4d:
pop edi
pop esi
pop ebx
add esp, 02Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
