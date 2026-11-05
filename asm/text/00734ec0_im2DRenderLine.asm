.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _im2DRenderLine
.text segment byte public use32 'CODE'
_im2DRenderLine:
mov ecx, dword ptr ds:[_RwEngineInstance]
jmp dword ptr [ecx + 028h]
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
