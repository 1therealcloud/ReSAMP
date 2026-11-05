.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _Z10CameraSizeP8RwCameraP6RwRectff:near
extern _Z12DefinedStatev:near
extern _Z13RwCameraClearP8RwCameraP6RwRGBAi:near
extern _Z19RsCameraBeginUpdateP8RwCamera:near
extern _ZN18CVisibilityPlugins19SetRenderWareCameraEP8RwCamera:near
extern _ZN5CDraw15ms_fAspectRatioE:byte
extern _ZN5CDraw20CalculateAspectRatioEv:near
extern _ZN5CDraw7ms_fFOVE:byte
extern _ZN7CClouds14RenderSkyPolysEv:near
extern _ZN7CMatrix6UpdateEv:near
extern unk_8631d4:byte
extern unk_b6fa2c:byte
extern unk_b72ca0:byte
public _Z29DoRWStuffStartOfFrame_Horizonsssssss
public loc_53d80d
.text segment byte public use32 'CODE'
_Z29DoRWStuffStartOfFrame_Horizonsssssss:
push ecx
fld dword ptr ds:[_ZN5CDraw7ms_fFOVE]
fmul dword ptr ds:[unk_8631d4]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
call near ptr _ZN5CDraw20CalculateAspectRatioEv
fstp st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
mov eax, dword ptr ds:[_ZN5CDraw15ms_fAspectRatioE]
fptan
push eax
push ecx
mov ecx, dword ptr ds:[Camera]
fstp st(0)
fstp dword ptr [esp]
push 0
push ecx
call near ptr _Z10CameraSizeP8RwCameraP6RwRectff
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _ZN18CVisibilityPlugins19SetRenderWareCameraEP8RwCamera
mov eax, dword ptr ds:[Camera]
push 6
push offset unk_b72ca0
push eax
call near ptr _Z13RwCameraClearP8RwCameraP6RwRGBAi
mov ecx, dword ptr ds:[Camera]
push ecx
call near ptr _Z19RsCameraBeginUpdateP8RwCamera
add esp, 024h
test eax, eax
jne short loc_53d80d
xor al, al
pop ecx
ret
loc_53d80d:
call near ptr _Z12DefinedStatev
mov ecx, offset unk_b6fa2c
call near ptr _ZN7CMatrix6UpdateEv
call near ptr _ZN7CClouds14RenderSkyPolysEv
mov al, 1
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
