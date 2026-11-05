.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
public dummy_4F2CA0
.text segment byte public use32 'CODE'
dummy_4F2CA0:
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
cmp eax, dword ptr [ecx + 094h]
seta al
ret
db 090h
.text ends
end
