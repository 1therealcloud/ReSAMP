.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gaProjectileInfo:byte
public GetProjectileInfo
.text segment byte public use32 'CODE'
GetProjectileInfo:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*8]
lea eax, [eax*4 + gaProjectileInfo]
ret
db 090h
.text ends
end
