.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public dummy_62EB80
public loc_62eb95
.text segment byte public use32 'CODE'
dummy_62EB80:
mov al, byte ptr [ecx + 8]
test al, al
je short loc_62eb95
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr [ecx + 4]
sub eax, edx
add eax, dword ptr [ecx]
ret
loc_62eb95:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
