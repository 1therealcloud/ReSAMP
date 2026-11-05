.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxManager_c14CreateFxSystemEP12FxSystemBP_cP5RwV3dP11RwMatrixTagh:near
extern _ZN11FxManager_c14FindFxSystemBPEPc:near
public _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
.text segment byte public use32 'CODE'
_ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 8]
push esi
push eax
mov eax, dword ptr [esp + 0Ch]
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN11FxManager_c14FindFxSystemBPEPc
push eax
mov ecx, esi
call near ptr _ZN11FxManager_c14CreateFxSystemEP12FxSystemBP_cP5RwV3dP11RwMatrixTagh
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
