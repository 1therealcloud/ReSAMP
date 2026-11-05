.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern _ZN18CVisibilityPlugins11m_alphaListE:byte
extern _ZN18CVisibilityPlugins12RenderAtomicEPvf:near
extern _ZN18CVisibilityPlugins14ms_pCameraPosnE:byte
extern _ZN18CVisibilityPlugins18ms_vehicleLod0DistE:byte
extern _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_:near
extern gVehicleDistanceFromCamera:byte
public _ZN18CVisibilityPlugins26RenderHeliTailRotorAlphaCBEP8RpAtomic
public loc_734225
public loc_73422c
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins26RenderHeliTailRotorAlphaCBEP8RpAtomic:
fld dword ptr ds:[gVehicleDistanceFromCamera]
sub esp, 0Ch
fcomp dword ptr ds:[_ZN18CVisibilityPlugins18ms_vehicleLod0DistE]
push edi
fnstsw ax
test ah, 5
jp near ptr loc_73422c
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [edi + 03Ch]
push ebx
mov ebx, dword ptr [eax + 4]
mov eax, dword ptr [edi + 4]
push esi
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
push ebx
mov esi, eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
fld dword ptr [esi + 030h]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins14ms_pCameraPosnE]
fsub dword ptr [ecx]
fld dword ptr [esi + 034h]
add esp, 8
fsub dword ptr [ecx + 4]
fld dword ptr [esi + 038h]
fsub dword ptr [ecx + 8]
fld dword ptr [eax + 4]
lea ecx, [esp + 0Ch]
fmul st(0), st(2)
fld st(3)
fmul dword ptr [eax]
faddp st(1), st(0)
mov dword ptr [esp + 0Ch], edi
mov dword ptr [esp + 010h], offset _ZN18CVisibilityPlugins12RenderAtomicEPvf
fld dword ptr [eax + 8]
fmul st(0), st(2)
push ecx
faddp st(1), st(0)
fchs
fld dword ptr [eax + 014h]
fmul st(0), st(3)
fld dword ptr [eax + 010h]
fmul st(0), st(5)
faddp st(1), st(0)
fld dword ptr [eax + 018h]
fmul st(0), st(3)
faddp st(1), st(0)
fsubp st(1), st(0)
fadd dword ptr ds:[gVehicleDistanceFromCamera]
fstp dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
fstp st(0)
mov ecx, offset _ZN18CVisibilityPlugins11m_alphaListE
call near ptr _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_
test eax, eax
pop esi
pop ebx
jne short loc_734225
push edi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
loc_734225:
mov eax, edi
pop edi
add esp, 0Ch
ret
loc_73422c:
mov eax, dword ptr [esp + 014h]
pop edi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
