.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4b8cc0
public loc_4b8cce
public loc_4b8cd5
public loc_4b8cde
.text segment byte public use32 'CODE'
sub_4b8cc0:
mov edx, dword ptr [ecx + 0Ch]
or eax, 0FFFFFFFFh
test edx, edx
je short loc_4b8cce
mov ecx, edx
jmp short loc_4b8cd5
loc_4b8cce:
mov ecx, dword ptr [ecx + 8]
test ecx, ecx
je short loc_4b8cde
loc_4b8cd5:
test ecx, ecx
je short loc_4b8cde
mov eax, dword ptr [ecx]
jmp dword ptr [eax + 4]
loc_4b8cde:
ret
db 090h
.text ends
end
