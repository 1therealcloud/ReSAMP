.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11PlayAndKillEv:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern aWater_hydrant:byte
extern g_fxMan:byte
extern unk_85a6e8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN4Fx_c19TriggerWaterHydrantER7CVector
public loc_4a0d7e
public loc_4a0d83
public loc_4a0dd9
.text segment byte public use32 'CODE'
_ZN4Fx_c19TriggerWaterHydrantER7CVector:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_4a0d7e
add eax, 030h
jmp short loc_4a0d83
loc_4a0d7e:
mov eax, offset unk_b6f02c
loc_4a0d83:
mov ecx, dword ptr [esp + 4]
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(2)
fmul st(0), st(3)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85a6e8]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_4a0dd9
push 0
push 0
push ecx
push offset aWater_hydrant
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
test eax, eax
je short loc_4a0dd9
mov ecx, eax
call near ptr _ZN10FxSystem_c11PlayAndKillEv
loc_4a0dd9:
ret 4
db 090h,090h,090h,090h
.text ends
end
