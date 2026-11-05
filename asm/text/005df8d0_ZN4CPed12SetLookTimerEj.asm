.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN4CPed12SetLookTimerEj
public loc_5df8e9
.text segment byte public use32 'CODE'
_ZN4CPed12SetLookTimerEj:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr [ecx + 0748h]
jbe short loc_5df8e9
mov edx, dword ptr [esp + 4]
add eax, edx
mov dword ptr [ecx + 0748h], eax
loc_5df8e9:
ret 4
db 090h,090h,090h,090h
.text ends
end
