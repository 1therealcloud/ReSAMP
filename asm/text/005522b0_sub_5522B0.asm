.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5522B0
public loc_5522d0
.text segment byte public use32 'CODE'
_sub_5522B0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 4]
push ebx
sub eax, dword ptr [ecx]
sar eax, 3
mov bl, byte ptr [edx + eax*1]
add edx, eax
or bl, 080h
mov byte ptr [edx], bl
cmp eax, dword ptr [ecx + 0Ch]
pop ebx
jge short loc_5522d0
mov dword ptr [ecx + 0Ch], eax
loc_5522d0:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
