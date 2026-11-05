.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN10ListItem_cC2Ev:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern _Znwj:near
extern _eh_handler_4a11e0:near
extern g_fxMan:byte
public _ZN4Fx_c14CreateEntityFxEP7CEntityPcP5RwV3dP11RwMatrixTag
public loc_4a1240
public loc_4a1242
public loc_4a1265
.text segment byte public use32 'CODE'
_ZN4Fx_c14CreateEntityFxEP7CEntityPcP5RwV3dP11RwMatrixTag:
mov eax, dword ptr fs:[0]
mov edx, dword ptr [esp + 8]
push -1
push offset _eh_handler_4a11e0
push eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr fs:[0], esp
push ebx
push esi
push edi
push 1
mov ebx, ecx
mov ecx, dword ptr [esp + 028h]
push eax
push ecx
push edx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
mov edi, eax
test edi, edi
je short loc_4a1265
push 010h
call near ptr _Znwj
mov esi, eax
add esp, 4
mov dword ptr [esp + 028h], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_4a1240
mov ecx, esi
call near ptr _ZN10ListItem_cC2Ev
jmp short loc_4a1242
loc_4a1240:
xor esi, esi
loc_4a1242:
mov eax, dword ptr [esp + 01Ch]
push esi
lea ecx, [ebx + 044h]
mov dword ptr [esp + 018h], 0FFFFFFFFh
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN6List_c7AddItemEP10ListItem_c
mov ecx, dword ptr [esi + 8]
call near ptr _ZN10FxSystem_c4PlayEv
loc_4a1265:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 010h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
