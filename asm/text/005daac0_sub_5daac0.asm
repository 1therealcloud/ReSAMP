.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9SetSurfaceProperties:near
extern surfaceProps:byte
extern unk_8d1328:byte
public sub_5daac0
.text segment byte public use32 'CODE'
sub_5daac0:
push 020h
push offset unk_8d1328
push offset surfaceProps
call near ptr _RwD3D9SetSurfaceProperties
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
