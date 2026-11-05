.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN6CPlane15IsAlreadyFlyingEv
.text segment byte public use32 'CODE'
_ZN6CPlane15IsAlreadyFlyingEv:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 0FFFFB1E0h
mov dword ptr [ecx + 09C0h], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
