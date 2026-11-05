.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTxdStore6AddRefEi:near
public _ZN14CBaseModelInfo6AddRefEv
.text segment byte public use32 'CODE'
_ZN14CBaseModelInfo6AddRefEv:
movsx eax, word ptr [ecx + 0Ah]
inc word ptr [ecx + 8]
push eax
call near ptr _ZN9CTxdStore6AddRefEi
pop ecx
ret
.text ends
end
