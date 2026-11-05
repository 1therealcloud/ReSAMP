.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer33m_snPPPPreviousTimeInMillisecondsE:byte
public _sub_459380
.text segment byte public use32 'CODE'
_sub_459380:
mov eax, dword ptr ds:[_ZN6CTimer33m_snPPPPreviousTimeInMillisecondsE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
