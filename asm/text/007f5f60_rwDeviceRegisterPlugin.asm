.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwD3D9RasterPluginAttach:near
public __rwDeviceRegisterPlugin
.text segment byte public use32 'CODE'
__rwDeviceRegisterPlugin:
jmp near ptr __rwD3D9RasterPluginAttach
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
