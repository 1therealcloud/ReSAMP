.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _defaultSurfaceProperties:byte
extern unk_8d62c0:byte
extern unk_8d62c4:byte
public __rpMaterialSetDefaultSurfaceProperties
public loc_74d897
.text segment byte public use32 'CODE'
__rpMaterialSetDefaultSurfaceProperties:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_74d897
mov dword ptr ds:[_defaultSurfaceProperties], 03F800000h
mov dword ptr ds:[unk_8d62c4], 03F800000h
mov dword ptr ds:[unk_8d62c0], 03F800000h
ret
loc_74d897:
mov ecx, dword ptr [eax]
mov dword ptr ds:[_defaultSurfaceProperties], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_8d62c0], edx
mov eax, dword ptr [eax + 8]
mov dword ptr ds:[unk_8d62c4], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
