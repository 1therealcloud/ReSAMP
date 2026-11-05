.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9RestoreDeviceCallback:byte
public __rwD3D9DeviceSetRestoreCallback
.text segment byte public use32 'CODE'
__rwD3D9DeviceSetRestoreCallback:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_D3D9RestoreDeviceCallback], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
