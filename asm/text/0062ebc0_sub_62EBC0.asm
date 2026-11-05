.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _sub_62EBC0
public loc_62ebd7
.text segment byte public use32 'CODE'
_sub_62EBC0:
mov al, byte ptr [ecx + 8]
test al, al
je short loc_62ebd7
mov edx, dword ptr [ecx]
mov byte ptr [ecx + 9], 1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, edx
sub dword ptr [ecx + 4], eax
loc_62ebd7:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
