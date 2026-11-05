.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _sub_4F5050
.text segment byte public use32 'CODE'
_sub_4F5050:
mov eax, dword ptr [ecx + 0D4h]
cmp eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
setb al
ret
.text ends
end
