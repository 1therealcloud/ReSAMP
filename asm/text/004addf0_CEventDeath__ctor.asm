.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __vt__CEventDeath:byte
public CEventDeath__ctor
.text segment byte public use32 'CODE'
CEventDeath__ctor:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
mov cl, byte ptr [esp + 4]
mov dword ptr [eax], offset __vt__CEventDeath
mov byte ptr [eax + 0Ch], cl
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [eax + 010h], edx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
