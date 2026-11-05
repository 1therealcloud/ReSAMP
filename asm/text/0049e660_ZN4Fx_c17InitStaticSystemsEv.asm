.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern aPrt_blood:byte
extern aPrt_boatsplash:byte
extern aPrt_bubble:byte
extern aPrt_cardebris:byte
extern aPrt_collisions:byte
extern aPrt_glass:byte
extern aPrt_gunshell:byte
extern aPrt_sand:byte
extern aPrt_sand2:byte
extern aPrt_smoke_huge:byte
extern aPrt_smokeii_3_:byte
extern aPrt_spark:byte
extern aPrt_spark_2:byte
extern aPrt_splash:byte
extern aPrt_wake:byte
extern aPrt_watersplas:byte
extern aPrt_wheeldirt:byte
extern g_fxMan:byte
public _ZN4Fx_c17InitStaticSystemsEv
.text segment byte public use32 'CODE'
_ZN4Fx_c17InitStaticSystemsEv:
sub esp, 0Ch
push esi
push 1
push 0
lea eax, [esp + 0Ch]
push eax
mov esi, ecx
push offset aPrt_blood
mov ecx, offset g_fxMan
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
push 0
lea ecx, [esp + 0Ch]
push ecx
push offset aPrt_boatsplash
mov ecx, offset g_fxMan
mov dword ptr [esi], eax
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
push 0
lea edx, [esp + 0Ch]
push edx
push offset aPrt_bubble
mov ecx, offset g_fxMan
mov dword ptr [esi + 4], eax
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
mov dword ptr [esi + 8], eax
push 0
lea eax, [esp + 0Ch]
push eax
push offset aPrt_cardebris
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
push 0
lea ecx, [esp + 0Ch]
push ecx
push offset aPrt_collisions
mov ecx, offset g_fxMan
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
push 0
lea edx, [esp + 0Ch]
push edx
push offset aPrt_gunshell
mov ecx, offset g_fxMan
mov dword ptr [esi + 010h], eax
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
mov dword ptr [esi + 014h], eax
push 0
lea eax, [esp + 0Ch]
push eax
push offset aPrt_sand
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
push 0
lea ecx, [esp + 0Ch]
push ecx
push offset aPrt_sand2
mov ecx, offset g_fxMan
mov dword ptr [esi + 018h], eax
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
push 0
lea edx, [esp + 0Ch]
push edx
push offset aPrt_smoke_huge
mov ecx, offset g_fxMan
mov dword ptr [esi + 01Ch], eax
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
mov dword ptr [esi + 020h], eax
push 0
lea eax, [esp + 0Ch]
push eax
push offset aPrt_smokeii_3_
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
push 0
lea ecx, [esp + 0Ch]
push ecx
push offset aPrt_spark
mov ecx, offset g_fxMan
mov dword ptr [esi + 024h], eax
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
push 0
lea edx, [esp + 0Ch]
push edx
push offset aPrt_spark_2
mov ecx, offset g_fxMan
mov dword ptr [esi + 028h], eax
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
mov dword ptr [esi + 02Ch], eax
push 0
lea eax, [esp + 0Ch]
push eax
push offset aPrt_splash
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
push 0
lea ecx, [esp + 0Ch]
push ecx
push offset aPrt_wake
mov ecx, offset g_fxMan
mov dword ptr [esi + 030h], eax
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
push 0
lea edx, [esp + 0Ch]
push edx
push offset aPrt_watersplas
mov ecx, offset g_fxMan
mov dword ptr [esi + 034h], eax
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
mov dword ptr [esi + 038h], eax
push 0
lea eax, [esp + 0Ch]
push eax
push offset aPrt_wheeldirt
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
push 1
push 0
lea ecx, [esp + 0Ch]
push ecx
push offset aPrt_glass
mov ecx, offset g_fxMan
mov dword ptr [esi + 03Ch], eax
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
mov dword ptr [esi + 040h], eax
pop esi
add esp, 0Ch
ret
db 090h,090h,090h
.text ends
end
