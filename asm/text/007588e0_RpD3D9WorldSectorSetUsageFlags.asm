.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c926ec:byte
public _RpD3D9WorldSectorSetUsageFlags
.text segment byte public use32 'CODE'
_RpD3D9WorldSectorSetUsageFlags:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr ds:[unk_c926ec]
mov eax, dword ptr [esp + 8]
mov dword ptr [edx + ecx*1], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
