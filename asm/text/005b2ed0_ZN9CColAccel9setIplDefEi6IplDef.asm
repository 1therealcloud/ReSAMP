.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColAccel9m_iplDefsE:byte
public _ZN9CColAccel9setIplDefEi6IplDef
.text segment byte public use32 'CODE'
_ZN9CColAccel9setIplDefEi6IplDef:
mov ecx, dword ptr ds:[_ZN9CColAccel9m_iplDefsE]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
imul edi, edi, 034h
add edi, ecx
mov ecx, 0Dh
lea esi, [esp + 010h]
rep movsd
pop edi
pop esi
ret
db 090h
.text ends
end
