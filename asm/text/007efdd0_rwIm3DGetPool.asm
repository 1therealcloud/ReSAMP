.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9c078:byte
public __rwIm3DGetPool
.text segment byte public use32 'CODE'
__rwIm3DGetPool:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9c078]
lea eax, [ecx + eax*1 + 038h]
ret
.text ends
end
