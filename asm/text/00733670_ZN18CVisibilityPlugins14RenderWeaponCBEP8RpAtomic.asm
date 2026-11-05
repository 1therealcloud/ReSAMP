.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern _ZN18CVisibilityPlugins14ms_pCameraPosnE:byte
extern _ZN18CVisibilityPlugins20ms_framePluginOffsetE:byte
extern unk_b6f118:byte
public _ZN18CVisibilityPlugins14RenderWeaponCBEP8RpAtomic
public loc_7336df
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins14RenderWeaponCBEP8RpAtomic:
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins20ms_framePluginOffsetE]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 03Ch]
mov eax, dword ptr [eax + 4]
mov esi, dword ptr [eax + ecx*1]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
fld dword ptr [eax + 030h]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins14ms_pCameraPosnE]
fsub dword ptr [ecx]
add eax, 030h
fld dword ptr [eax + 4]
add esp, 4
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld dword ptr ds:[unk_b6f118]
fmul dword ptr [esi + 018h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_7336df
push edi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
loc_7336df:
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
