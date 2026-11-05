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
extern _ZN18CVisibilityPlugins21ms_bigVehicleLod0DistE:byte
extern _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_:near
extern gVehicleDistanceFromCamera:byte
extern g_blendDist_:byte
public _ZN18CVisibilityPlugins22RenderHeliRotorAlphaCBEP8RpAtomic
public loc_734155
public loc_73415c
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins22RenderHeliRotorAlphaCBEP8RpAtomic:
fld dword ptr ds:[gVehicleDistanceFromCamera]
sub esp, 0Ch
fcomp dword ptr ds:[_ZN18CVisibilityPlugins21ms_bigVehicleLod0DistE]
push edi
fnstsw ax
test ah, 5
jp near ptr loc_73415c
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
fld dword ptr [eax + 024h]
lea ecx, [esp + 0Ch]
fmul st(0), st(2)
push ecx
mov ecx, offset _ZN18CVisibilityPlugins11m_alphaListE
fld dword ptr [eax + 020h]
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [eax + 028h]
fmul st(0), st(2)
faddp st(1), st(0)
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 014h], offset _ZN18CVisibilityPlugins12RenderAtomicEPvf
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr ds:[gVehicleDistanceFromCamera]
fstp dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
fstp st(0)
call near ptr _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_
test eax, eax
pop esi
pop ebx
jne short loc_734155
push edi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
loc_734155:
mov eax, edi
pop edi
add esp, 0Ch
ret
loc_73415c:
mov eax, dword ptr [esp + 014h]
pop edi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
