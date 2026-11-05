.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9RestoreDeviceCallback:byte
public __rwD3D9DeviceGetRestoreCallback
.text segment byte public use32 'CODE'
__rwD3D9DeviceGetRestoreCallback:
mov eax, dword ptr ds:[_D3D9RestoreDeviceCallback]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
