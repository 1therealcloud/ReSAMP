.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern UVAnimOffset:byte
public _RpMaterialUVAnimGetInterpolator
.text segment byte public use32 'CODE'
_RpMaterialUVAnimGetInterpolator:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[UVAnimOffset]
lea edx, [ecx + eax*4 + 8]
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [edx + eax*1]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
