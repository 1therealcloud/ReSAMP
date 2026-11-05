.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11RwV3dLengthPK5RwV3d:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern _ZN18CVisibilityPlugins14ms_pCameraPosnE:byte
extern unk_858ee4:byte
extern unk_859000:byte
public _ZN18CVisibilityPlugins21RenderObjNormalAtomicEP8RpAtomic
public loc_732462
public loc_732464
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins21RenderObjNormalAtomicEP8RpAtomic:
sub esp, 0Ch
push esi
push edi
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [edi + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov esi, eax
fld dword ptr [esi + 030h]
mov eax, dword ptr ds:[_ZN18CVisibilityPlugins14ms_pCameraPosnE]
fsub dword ptr [eax]
lea ecx, [esp + 0Ch]
push ecx
fstp dword ptr [esp + 010h]
fld dword ptr [esi + 034h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esi + 038h]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
call near ptr _Z11RwV3dLengthPK5RwV3d
fld dword ptr [esi + 014h]
fmul dword ptr [esp + 014h]
add esp, 8
fld dword ptr [esi + 010h]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fld dword ptr [esi + 018h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld st(1)
fmul dword ptr ds:[unk_858ee4]
fcompp
fnstsw ax
test ah, 041h
jne short loc_732462
fcomp dword ptr ds:[unk_859000]
fnstsw ax
test ah, 041h
jne short loc_732464
mov eax, edi
pop edi
pop esi
add esp, 0Ch
ret
loc_732462:
fstp st(0)
loc_732464:
push edi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
mov eax, edi
pop edi
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
