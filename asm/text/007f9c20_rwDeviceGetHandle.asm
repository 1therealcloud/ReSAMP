.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?rwD3D9DriverDevice@?1??_rwDeviceGetHandle@@9@9:byte
public __rwDeviceGetHandle
.text segment byte public use32 'CODE'
__rwDeviceGetHandle:
mov eax, offset ?rwD3D9DriverDevice@?1??_rwDeviceGetHandle@@9@9
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
