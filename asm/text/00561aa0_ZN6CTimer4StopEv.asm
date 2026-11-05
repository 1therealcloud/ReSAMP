.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTimer__m_snTimeInMillisecondsNonClipped:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer30m_snPreviousTimeInMillisecondsE:byte
extern _ZN6CTimer31m_snPPreviousTimeInMillisecondsE:byte
extern _ZN6CTimer32m_snPPPreviousTimeInMillisecondsE:byte
extern _ZN6CTimer33m_snPPPPreviousTimeInMillisecondsE:byte
extern _ZN6CTimer40m_snPreviousTimeInMillisecondsNonClippedE:byte
extern _enableTimedebug:byte
public _ZN6CTimer4StopEv
.text segment byte public use32 'CODE'
_ZN6CTimer4StopEv:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[_ZN6CTimer33m_snPPPPreviousTimeInMillisecondsE], eax
mov dword ptr ds:[_ZN6CTimer32m_snPPPreviousTimeInMillisecondsE], eax
mov dword ptr ds:[_ZN6CTimer31m_snPPreviousTimeInMillisecondsE], eax
mov dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE], eax
mov eax, dword ptr ds:[CTimer__m_snTimeInMillisecondsNonClipped]
mov byte ptr ds:[_enableTimedebug], 0
mov dword ptr ds:[_ZN6CTimer40m_snPreviousTimeInMillisecondsNonClippedE], eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
