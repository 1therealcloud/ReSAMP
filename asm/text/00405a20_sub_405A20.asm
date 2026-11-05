.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_405A20
public loc_405a4e
.text segment byte public use32 'CODE'
_sub_405A20:
mov edx, dword ptr [esp + 4]
push ebx
sub edx, dword ptr [ecx]
mov eax, 04EC4EC4Fh
imul edx
sar edx, 4
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [ecx + 4]
mov bl, byte ptr [eax + edx*1]
add eax, edx
or bl, 080h
mov byte ptr [eax], bl
cmp edx, dword ptr [ecx + 0Ch]
pop ebx
jge short loc_405a4e
mov dword ptr [ecx + 0Ch], edx
loc_405a4e:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
