.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:near
extern g_fxMan:byte
public _ZN4Fx_c17ExitStaticSystemsEv
.text segment byte public use32 'CODE'
_ZN4Fx_c17ExitStaticSystemsEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov ecx, dword ptr [esi + 4]
push ecx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov edx, dword ptr [esi + 8]
push edx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov eax, dword ptr [esi + 0Ch]
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov ecx, dword ptr [esi + 010h]
push ecx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov edx, dword ptr [esi + 014h]
push edx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov eax, dword ptr [esi + 018h]
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov ecx, dword ptr [esi + 01Ch]
push ecx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov edx, dword ptr [esi + 020h]
push edx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov eax, dword ptr [esi + 024h]
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov ecx, dword ptr [esi + 028h]
push ecx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov edx, dword ptr [esi + 02Ch]
push edx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov eax, dword ptr [esi + 030h]
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov ecx, dword ptr [esi + 034h]
push ecx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov edx, dword ptr [esi + 038h]
push edx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov eax, dword ptr [esi + 03Ch]
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov ecx, dword ptr [esi + 040h]
push ecx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
