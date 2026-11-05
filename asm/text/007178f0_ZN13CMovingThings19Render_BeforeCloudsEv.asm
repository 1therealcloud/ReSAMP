.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPlaneTrails6RenderEv:near
public _ZN13CMovingThings19Render_BeforeCloudsEv
.text segment byte public use32 'CODE'
_ZN13CMovingThings19Render_BeforeCloudsEv:
jmp near ptr _ZN12CPlaneTrails6RenderEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
