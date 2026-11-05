.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c926e8:byte
public _RpD3D9GeometrySetUsageFlags
.text segment byte public use32 'CODE'
_RpD3D9GeometrySetUsageFlags:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr ds:[unk_c926e8]
mov eax, dword ptr [esp + 8]
mov dword ptr [edx + ecx*1], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
