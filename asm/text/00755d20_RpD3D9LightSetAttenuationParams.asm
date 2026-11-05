.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c926b0:byte
public _RpD3D9LightSetAttenuationParams
.text segment byte public use32 'CODE'
_RpD3D9LightSetAttenuationParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c926b0]
lea edx, [ecx + eax*1 + 4]
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
