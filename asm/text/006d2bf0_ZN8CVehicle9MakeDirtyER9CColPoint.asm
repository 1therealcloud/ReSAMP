.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14SurfaceInfos_c13MakesCarCleanEj:near
extern _ZN14SurfaceInfos_c13MakesCarDirtyEj:near
extern _ZN14SurfaceInfos_c7IsWaterEj:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN8CWeather4RainE:byte
extern fOne:byte
extern g_surfaceInfos:byte
extern unk_858b38:byte
extern unk_858b48:byte
extern unk_858b90:byte
extern unk_858c58:byte
extern unk_858cc4:byte
extern unk_858cec:byte
extern unk_859934:byte
extern unk_859cd8:byte
public _ZN8CVehicle9MakeDirtyER9CColPoint
public loc_6d2c98
public loc_6d2d19
public loc_6d2d3e
public loc_6d2d44
.text segment byte public use32 'CODE'
_ZN8CVehicle9MakeDirtyER9CColPoint:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
movzx eax, byte ptr [edi + 023h]
mov esi, ecx
push eax
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c7IsWaterEj
test al, al
jne near ptr loc_6d2d19
fld dword ptr ds:[_ZN8CWeather4RainE]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 1
je near ptr loc_6d2d19
movzx ecx, byte ptr [edi + 023h]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c13MakesCarDirtyEj
test al, al
je short loc_6d2c98
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_859934]
fnstsw ax
test ah, 041h
jne near ptr loc_6d2d44
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_859cd8]
fadd dword ptr [esi + 04B0h]
fld dword ptr ds:[unk_858b48]
fcomp st(1)
fnstsw ax
test ah, 5
jp near ptr loc_6d2d3e
fstp st(0)
pop edi
fld dword ptr ds:[unk_858b48]
fstp dword ptr [esi + 04B0h]
pop esi
ret 4
loc_6d2c98:
movzx edx, byte ptr [edi + 023h]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c13MakesCarCleanEj
test al, al
je near ptr loc_6d2d44
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858cec]
fnstsw ax
test ah, 041h
jne short loc_6d2d44
fld dword ptr [esi + 04B0h]
fcomp dword ptr ds:[unk_858b90]
fnstsw ax
test ah, 041h
jne short loc_6d2d44
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fsubr dword ptr [esi + 04B0h]
fld dword ptr ds:[unk_858b90]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6d2d3e
fstp st(0)
pop edi
fld dword ptr ds:[unk_858b90]
fstp dword ptr [esi + 04B0h]
pop esi
ret 4
loc_6d2d19:
fld dword ptr [esi + 04B0h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6d2d44
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858c58]
fsubr dword ptr [esi + 04B0h]
loc_6d2d3e:
fstp dword ptr [esi + 04B0h]
loc_6d2d44:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
