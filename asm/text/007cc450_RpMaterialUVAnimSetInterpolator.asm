.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern UVAnimOffset:byte
public _RpMaterialUVAnimSetInterpolator
.text segment byte public use32 'CODE'
_RpMaterialUVAnimSetInterpolator:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr ds:[UVAnimOffset]
lea edx, [ecx + eax*4 + 8]
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr [edx + eax*1], ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
