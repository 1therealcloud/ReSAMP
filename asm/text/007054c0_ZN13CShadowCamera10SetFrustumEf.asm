.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21RwCameraSetViewWindowP8RwCameraPK5RwV2d:near
extern _Z23RwCameraSetFarClipPlaneP8RwCameraf:near
extern _Z24RwCameraSetNearClipPlaneP8RwCameraf:near
extern unk_858cdc:byte
public _ZN13CShadowCamera10SetFrustumEf
.text segment byte public use32 'CODE'
_ZN13CShadowCamera10SetFrustumEf:
sub esp, 8
fld dword ptr [esp + 0Ch]
push esi
mov esi, ecx
db 0DCh,0C0h ; fadd st(0), st(0)
mov eax, dword ptr [esi]
push ecx
fstp dword ptr [esp]
push eax
call near ptr _Z23RwCameraSetFarClipPlaneP8RwCameraf
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858cdc]
mov ecx, dword ptr [esi]
add esp, 4
fstp dword ptr [esp]
push ecx
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
mov edx, dword ptr [esp + 018h]
mov eax, edx
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [esi]
push ecx
push edx
mov dword ptr [esp + 018h], eax
call near ptr _Z21RwCameraSetViewWindowP8RwCameraPK5RwV2d
mov eax, dword ptr [esi]
add esp, 010h
pop esi
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
