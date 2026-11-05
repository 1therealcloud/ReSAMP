.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN13CCarGenerator8SwitchOnEv
.text segment byte public use32 'CODE'
_ZN13CCarGenerator8SwitchOnEv:
mov word ptr [ecx + 01Ah], 0FFFFh
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 4
mov dword ptr [ecx + 014h], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
