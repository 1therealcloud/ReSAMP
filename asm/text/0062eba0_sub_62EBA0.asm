.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _sub_62EBA0
public loc_62ebaf
.text segment byte public use32 'CODE'
_sub_62EBA0:
mov al, byte ptr [ecx + 8]
test al, al
je short loc_62ebaf
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, dword ptr [ecx]
ret
loc_62ebaf:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
