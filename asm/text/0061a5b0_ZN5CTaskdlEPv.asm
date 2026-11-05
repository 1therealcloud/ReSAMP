.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools12ms_pTaskPoolE:byte
public _ZN5CTaskdlEPv
public loc_61a5d8
.text segment byte public use32 'CODE'
_ZN5CTaskdlEPv:
mov ecx, dword ptr ds:[_ZN6CPools12ms_pTaskPoolE]
mov eax, dword ptr [esp + 4]
push ebx
sub eax, dword ptr [ecx]
mov edx, ecx
mov ecx, dword ptr [ecx + 4]
sar eax, 7
mov bl, byte ptr [ecx + eax*1]
add ecx, eax
or bl, 080h
mov byte ptr [ecx], bl
cmp eax, dword ptr [edx + 0Ch]
pop ebx
jge short loc_61a5d8
mov dword ptr [edx + 0Ch], eax
loc_61a5d8:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
