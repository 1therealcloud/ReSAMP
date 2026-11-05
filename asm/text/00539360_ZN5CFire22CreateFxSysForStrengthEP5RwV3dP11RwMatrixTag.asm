.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern aFire:byte
extern aFire_large:byte
extern aFire_med:byte
extern fOne:byte
extern g_fxMan:byte
extern unk_858ca0:byte
public _ZN5CFire22CreateFxSysForStrengthEP5RwV3dP11RwMatrixTag
public loc_539376
public loc_539399
public loc_5393ba
public loc_5393c9
public loc_5393e2
.text segment byte public use32 'CODE'
_ZN5CFire22CreateFxSysForStrengthEP5RwV3dP11RwMatrixTag:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 024h]
test ecx, ecx
je short loc_539376
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 024h], 0
loc_539376:
fld dword ptr [esi + 01Ch]
push 1
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jp short loc_539399
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
push eax
push ecx
push offset aFire
jmp short loc_5393c9
loc_539399:
fld dword ptr [esi + 01Ch]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
jp short loc_5393ba
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
push edx
push eax
push offset aFire_med
jmp short loc_5393c9
loc_5393ba:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
push ecx
push edx
push offset aFire_large
loc_5393c9:
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
mov ecx, eax
test ecx, ecx
mov dword ptr [esi + 024h], eax
pop esi
je short loc_5393e2
call near ptr _ZN10FxSystem_c4PlayEv
loc_5393e2:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
