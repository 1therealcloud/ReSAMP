.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_8700A8__m24:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _sub_672C90
.text segment byte public use32 'CODE'
_sub_672C90:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 064h], eax
mov dword ptr [ecx + 068h], 0FFFFFFFFh
mov byte ptr [ecx + 06Ch], 1
jmp near ptr CTask_8700A8__m24
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
