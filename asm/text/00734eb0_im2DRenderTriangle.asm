.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _im2DRenderTriangle
.text segment byte public use32 'CODE'
_im2DRenderTriangle:
mov edx, dword ptr ds:[_RwEngineInstance]
jmp dword ptr [edx + 02Ch]
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
