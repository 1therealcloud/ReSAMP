.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9c078:byte
public _RwIm3DGetTransformPipeline
.text segment byte public use32 'CODE'
_RwIm3DGetTransformPipeline:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9c078]
mov eax, dword ptr [ecx + eax*1]
ret
db 090h
.text ends
end
