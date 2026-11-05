.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern _ZN18CVisibilityPlugins11m_alphaListE:byte
extern _ZN18CVisibilityPlugins12RenderAtomicEPvf:near
extern _ZN18CVisibilityPlugins19ms_cullBigCompsDistE:byte
extern _ZN18CVisibilityPlugins21ms_atomicPluginOffsetE:byte
extern _ZN18CVisibilityPlugins21ms_bigVehicleLod0DistE:byte
extern _ZN18CVisibilityPlugins29GetDotProductWithCameraVectorEP11RwMatrixTagS1_j:near
extern _ZN18CVisibilityPlugins33ms_vehicleLod0RenderMultiPassDistE:byte
extern _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_:near
extern fZero:byte
extern gVehicleDistanceFromCamera:byte
extern unk_858b1c:byte
extern unk_858cc4:byte
extern unk_858fc4:byte
extern unk_c88020:byte
public _ZN18CVisibilityPlugins39RenderVehicleHiDetailAlphaCB_BigVehicleEP8RpAtomic
public loc_7343af
public loc_7343b4
public loc_73444c
public loc_734475
public loc_73447e
public loc_734494
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins39RenderVehicleHiDetailAlphaCB_BigVehicleEP8RpAtomic:
fld dword ptr ds:[gVehicleDistanceFromCamera]
sub esp, 010h
fcomp dword ptr ds:[_ZN18CVisibilityPlugins21ms_bigVehicleLod0DistE]
push ebx
push esi
mov esi, dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp near ptr loc_734494
fld dword ptr ds:[gVehicleDistanceFromCamera]
fcomp dword ptr ds:[_ZN18CVisibilityPlugins33ms_vehicleLod0RenderMultiPassDistE]
fnstsw ax
test ah, 5
mov eax, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
jp short loc_7343af
and byte ptr [eax + esi*1 + 3], 0DFh
jmp short loc_7343b4
loc_7343af:
or byte ptr [eax + esi*1 + 3], 020h
loc_7343b4:
mov eax, dword ptr [esi + 03Ch]
push ebp
push edi
mov edi, dword ptr [eax + 4]
mov eax, dword ptr [esi + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
movzx ebx, word ptr [ecx + esi*1 + 2]
add esp, 4
push ebx
push edi
mov ebp, eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
add esp, 4
push eax
push ebp
call near ptr _ZN18CVisibilityPlugins29GetDotProductWithCameraVectorEP11RwMatrixTagS1_j
fstp dword ptr [esp + 01Ch]
add esp, 0Ch
fld dword ptr ds:[gVehicleDistanceFromCamera]
pop edi
fcomp dword ptr ds:[_ZN18CVisibilityPlugins19ms_cullBigCompsDistE]
pop ebp
fnstsw ax
test ah, 041h
jne short loc_73444c
test bh, 4
jne short loc_73444c
fld dword ptr ds:[unk_c88020]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp short loc_73444c
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_73444c
test bl, bl
js short loc_734494
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
fld dword ptr ds:[gVehicleDistanceFromCamera]
fmul dword ptr ds:[unk_858b1c]
fcompp
fnstsw ax
test ah, 5
jnp short loc_734494
loc_73444c:
test bl, 040h
fld dword ptr ds:[gVehicleDistanceFromCamera]
mov ecx, offset _ZN18CVisibilityPlugins11m_alphaListE
mov dword ptr [esp + 010h], offset _ZN18CVisibilityPlugins12RenderAtomicEPvf
mov dword ptr [esp + 0Ch], esi
je short loc_734475
fsub dword ptr ds:[unk_858fc4]
lea edx, [esp + 0Ch]
push edx
jmp short loc_73447e
loc_734475:
fadd dword ptr [esp + 8]
lea eax, [esp + 0Ch]
push eax
loc_73447e:
fstp dword ptr [esp + 018h]
call near ptr _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_
test eax, eax
jne short loc_734494
push esi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
loc_734494:
mov eax, esi
pop esi
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
