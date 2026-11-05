.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _sub_721D70
public loc_721d83
.text segment byte public use32 'CODE'
_sub_721D70:
mov edx, dword ptr [ecx + 01Ch]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, edx
cmp eax, dword ptr [ecx + 020h]
jb short loc_721d83
mov byte ptr [ecx + 018h], 0
loc_721d83:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
