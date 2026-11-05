.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleeEntity__m24:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public CTaskComplexFleeShooting__m24
.text segment byte public use32 'CODE'
CTaskComplexFleeShooting__m24:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 048h], eax
mov dword ptr [ecx + 04Ch], 0FFFFFFFFh
mov byte ptr [ecx + 050h], 1
jmp near ptr CTaskComplexSmartFleeEntity__m24
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
