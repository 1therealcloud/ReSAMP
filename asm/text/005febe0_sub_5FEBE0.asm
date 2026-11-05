.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _sub_5FEBE0
.text segment byte public use32 'CODE'
_sub_5FEBE0:
mov eax, ecx
xor ecx, ecx
mov byte ptr [eax], cl
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov byte ptr [eax + 0Ch], cl
mov byte ptr [eax + 0Dh], cl
mov byte ptr [eax + 014h], cl
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov byte ptr [eax + 0Ch], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
