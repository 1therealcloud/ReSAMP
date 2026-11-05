.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _Z10CameraSizeP8RwCameraP6RwRectff:near
extern _Z13RwCameraClearP8RwCameraP6RwRGBAi:near
extern _Z19RsCameraBeginUpdateP8RwCamera:near
extern _ZN18CVisibilityPlugins19SetRenderWareCameraEP8RwCamera:near
extern _ZN5CDraw15ms_fAspectRatioE:byte
extern _ZN5CDraw20CalculateAspectRatioEv:near
extern _ZN5CDraw7ms_fFOVE:byte
extern _ZN5CFont12SetAlphaFadeEf:near
extern _ZN9CSprite2d12InitPerFrameEv:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBAS5_S5_S5_:near
extern unk_8631d4:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _Z21DoRWStuffStartOfFramesssssss
public loc_53d746
public loc_53d795
.text segment byte public use32 'CODE'
_Z21DoRWStuffStartOfFramesssssss:
sub esp, 018h
push ebx
call near ptr _ZN5CDraw20CalculateAspectRatioEv
fstp st(0)
push 0437F0000h
call near ptr _ZN5CFont12SetAlphaFadeEf
fld dword ptr ds:[_ZN5CDraw7ms_fFOVE]
fmul dword ptr ds:[unk_8631d4]
mov cl, byte ptr [esp + 028h]
mov al, byte ptr [esp + 024h]
mov dl, byte ptr [esp + 02Ch]
fptan
mov bx, word ptr [esp + 03Ch]
mov byte ptr [esp + 9], cl
mov cl, byte ptr [esp + 034h]
mov byte ptr [esp + 8], al
mov al, byte ptr [esp + 030h]
add esp, 4
mov byte ptr [esp + 8], al
mov eax, dword ptr ds:[_ZN5CDraw15ms_fAspectRatioE]
push eax
push ecx
mov byte ptr [esp + 011h], cl
mov ecx, dword ptr ds:[Camera]
mov byte ptr [esp + 0Eh], dl
mov dl, byte ptr [esp + 03Ch]
mov byte ptr [esp + 0Fh], bl
mov byte ptr [esp + 012h], dl
mov byte ptr [esp + 013h], bl
fstp st(0)
fstp dword ptr [esp]
push 0
push ecx
call near ptr _Z10CameraSizeP8RwCameraP6RwRectff
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _ZN18CVisibilityPlugins19SetRenderWareCameraEP8RwCamera
mov ecx, dword ptr ds:[Camera]
push 2
lea eax, [esp + 01Ch]
push eax
push ecx
call near ptr _Z13RwCameraClearP8RwCameraP6RwRGBAi
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z19RsCameraBeginUpdateP8RwCamera
add esp, 024h
test eax, eax
jne short loc_53d746
xor al, al
pop ebx
add esp, 018h
ret
loc_53d746:
call near ptr _ZN9CSprite2d12InitPerFrameEv
test bx, bx
je short loc_53d795
fild dword ptr ds:[unk_c17044]
lea eax, [esp + 4]
push eax
lea ecx, [esp + 8]
push ecx
lea edx, [esp + 010h]
fstp dword ptr [esp + 01Ch]
fild dword ptr ds:[unk_c17048]
push edx
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 01Ch]
fstp dword ptr [esp + 020h]
push ecx
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 02Ch], 0
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBAS5_S5_S5_
add esp, 014h
loc_53d795:
mov al, 1
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h
.text ends
end
