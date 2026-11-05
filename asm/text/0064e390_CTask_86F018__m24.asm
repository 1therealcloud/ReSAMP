.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_64cda0:near
public CTask_86F018__m24
.text segment byte public use32 'CODE'
CTask_86F018__m24:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 020h], eax
mov dword ptr [esp + 4], 0387h
jmp near ptr sub_64cda0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
