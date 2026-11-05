.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c924d8:byte
public _RpClumpRemoveCamera
.text segment byte public use32 'CODE'
_RpClumpRemoveCamera:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[unk_c924d8]
add eax, ecx
mov edx, dword ptr [eax + 8]
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
xor ecx, ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax], ecx
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h
.text ends
end
