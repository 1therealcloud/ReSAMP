.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_c228a4:byte
public dummy_6E76E0
.text segment byte public use32 'CODE'
dummy_6E76E0:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_c228a4], eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
