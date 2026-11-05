.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _ZN18CVisibilityPlugins14ms_pCameraPosnE:byte
extern gVehicleDistanceFromCamera:byte
extern unk_c88020:byte
public _ZN18CVisibilityPlugins21SetupVehicleVariablesEP7RpClump
public loc_7331da
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins21SetupVehicleVariablesEP7RpClump:
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax], 2
jne short loc_7331da
push esi
mov esi, dword ptr [eax + 4]
push esi
call near ptr _Z13RwFrameGetLTMP7RwFrame
fld dword ptr [eax + 030h]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins14ms_pCameraPosnE]
fsub dword ptr [ecx]
add esp, 4
fld dword ptr [eax + 034h]
add eax, 030h
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr ds:[gVehicleDistanceFromCamera]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esi + 040h]
fsubr dword ptr [ecx]
fld dword ptr [esi + 044h]
fsubr dword ptr [ecx + 4]
fld dword ptr [esi + 048h]
fsubr dword ptr [ecx + 8]
fld st(1)
fmul st(0), st(2)
pop esi
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fxch st(1)
fxch st(2)
fpatan
fstp st(1)
fstp dword ptr ds:[unk_c88020]
loc_7331da:
ret
db 090h,090h,090h,090h,090h
.text ends
end
