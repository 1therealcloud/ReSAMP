.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9a508:byte
public __rwD3D9RWGetRasterStage
.text segment byte public use32 'CODE'
__rwD3D9RWGetRasterStage:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2]
mov eax, dword ptr [eax*8 + unk_c9a508]
ret
db 090h
.text ends
end
