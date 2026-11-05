.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c926b0:byte
public _RpD3D9LightGetAttenuationParams
.text segment byte public use32 'CODE'
_RpD3D9LightGetAttenuationParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c926b0]
lea edx, [ecx + eax*1 + 4]
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [edx]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
