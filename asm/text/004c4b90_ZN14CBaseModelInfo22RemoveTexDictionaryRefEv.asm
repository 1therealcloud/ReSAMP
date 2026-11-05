.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTxdStore9RemoveRefEi:near
public _ZN14CBaseModelInfo22RemoveTexDictionaryRefEv
.text segment byte public use32 'CODE'
_ZN14CBaseModelInfo22RemoveTexDictionaryRefEv:
movsx eax, word ptr [ecx + 0Ah]
push eax
call near ptr _ZN9CTxdStore9RemoveRefEi
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
