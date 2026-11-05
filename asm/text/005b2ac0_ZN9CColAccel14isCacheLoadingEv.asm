.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColAccel13m_iCacheStateE:byte
public _ZN9CColAccel14isCacheLoadingEv
.text segment byte public use32 'CODE'
_ZN9CColAccel14isCacheLoadingEv:
mov ecx, dword ptr ds:[_ZN9CColAccel13m_iCacheStateE]
xor eax, eax
cmp ecx, 2
sete al
ret
db 090h
.text ends
end
