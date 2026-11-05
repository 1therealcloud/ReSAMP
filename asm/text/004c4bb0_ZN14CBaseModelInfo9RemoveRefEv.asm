.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTxdStore9RemoveRefEi:near
public _ZN14CBaseModelInfo9RemoveRefEv
.text segment byte public use32 'CODE'
_ZN14CBaseModelInfo9RemoveRefEv:
movsx eax, word ptr [ecx + 0Ah]
dec word ptr [ecx + 8]
push eax
call near ptr _ZN9CTxdStore9RemoveRefEi
pop ecx
ret
.text ends
end
