.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CurrentPresetView:byte
extern _NumPresetViews:byte
extern _PresetViews:byte
extern _Xaxis:byte
extern _Yaxis:byte
extern _Z13RwFrameRotateP7RwFramePK5RwV3df15RwOpCombineType:near
extern _Z16RwFrameTranslateP7RwFramePK5RwV3d15RwOpCombineType:near
extern _Z18RwFrameSetIdentityP7RwFrame:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _Z23RwCameraSetFarClipPlaneP8RwCameraf:near
extern _Z24RwCameraSetNearClipPlaneP8RwCameraf:near
public _RsSetPresetView
public loc_6197c6
public loc_6197d2
public loc_619831
.text segment byte public use32 'CODE'
_RsSetPresetView:
push ebx
mov ebx, dword ptr [esp + 8]
test ebx, ebx
je near ptr loc_619831
mov eax, dword ptr ds:[_NumPresetViews]
test eax, eax
je near ptr loc_619831
mov ecx, dword ptr [esp + 0Ch]
cmp ecx, eax
jge near ptr loc_619831
test ecx, ecx
jl near ptr loc_619831
sub eax, ecx
push esi
mov esi, dword ptr ds:[_PresetViews]
dec eax
test eax, eax
push edi
mov edi, dword ptr [ebx + 4]
mov dword ptr ds:[_CurrentPresetView], ecx
jle short loc_6197d2
loc_6197c6:
test esi, esi
je short loc_6197d2
mov esi, dword ptr [esi + 020h]
dec eax
test eax, eax
jg short loc_6197c6
loc_6197d2:
push edi
call near ptr _Z18RwFrameSetIdentityP7RwFrame
fld dword ptr [esi + 0Ch]
add esp, 4
fchs
push 0
push ecx
fstp dword ptr [esp]
push offset _Xaxis
push edi
call near ptr _Z13RwFrameRotateP7RwFramePK5RwV3df15RwOpCombineType
mov eax, dword ptr [esi + 010h]
push 2
push eax
push offset _Yaxis
push edi
call near ptr _Z13RwFrameRotateP7RwFramePK5RwV3df15RwOpCombineType
push 2
push esi
push edi
call near ptr _Z16RwFrameTranslateP7RwFramePK5RwV3d15RwOpCombineType
push edi
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
mov ecx, dword ptr [esi + 014h]
push ecx
push ebx
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
mov edx, dword ptr [esi + 018h]
push edx
push ebx
call near ptr _Z23RwCameraSetFarClipPlaneP8RwCameraf
add esp, 040h
pop edi
pop esi
mov eax, 1
pop ebx
ret
loc_619831:
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
