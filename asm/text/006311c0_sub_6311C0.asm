.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _sub_6311C0
.text segment byte public use32 'CODE'
_sub_6311C0:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 0Ch], eax
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 014h], edx
mov dword ptr [ecx + 018h], eax
mov byte ptr [ecx + 01Ch], 1
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
