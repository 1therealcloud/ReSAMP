.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c16CopyParentMatrixEv:near
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern aWater_ripples:byte
extern g_fxMan:byte
public _ZN15CTaskSimpleSwim14CreateFxSystemEP4CPedP11RwMatrixTag
public loc_68aa3f
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleSwim14CreateFxSystemEP4CPedP11RwMatrixTag:
sub esp, 0Ch
mov eax, dword ptr [esp + 014h]
push esi
push 0
mov esi, ecx
push eax
lea ecx, [esp + 0Ch]
push ecx
push offset aWater_ripples
mov ecx, offset g_fxMan
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
test eax, eax
mov dword ptr [esi + 05Ch], eax
je short loc_68aa3f
mov ecx, eax
call near ptr _ZN10FxSystem_c16CopyParentMatrixEv
mov ecx, dword ptr [esi + 05Ch]
call near ptr _ZN10FxSystem_c4PlayEv
loc_68aa3f:
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
