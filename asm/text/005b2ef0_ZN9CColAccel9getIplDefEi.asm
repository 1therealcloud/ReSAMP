.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColAccel9m_iplDefsE:byte
public _ZN9CColAccel9getIplDefEi
.text segment byte public use32 'CODE'
_ZN9CColAccel9getIplDefEi:
mov eax, dword ptr ds:[_ZN9CColAccel9m_iplDefsE]
push esi
mov esi, dword ptr [esp + 0Ch]
imul esi, esi, 034h
add esi, eax
mov eax, dword ptr [esp + 8]
push edi
mov ecx, 0Dh
mov edi, eax
rep movsd
pop edi
pop esi
ret
.text ends
end
