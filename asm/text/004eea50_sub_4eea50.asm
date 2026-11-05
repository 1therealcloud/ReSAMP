.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4eea50
public loc_4eea66
public loc_4eea76
public loc_4eea7c
.text segment byte public use32 'CODE'
sub_4eea50:
mov al, byte ptr [ecx + 0814h]
test al, al
jne short loc_4eea7c
mov edx, dword ptr [esp + 4]
lea eax, [ecx + 020h]
mov ecx, 040h
loc_4eea66:
cmp dword ptr [eax], 1
jne short loc_4eea76
cmp dword ptr [eax - 018h], edx
jne short loc_4eea76
mov dword ptr [eax], 2
loc_4eea76:
add eax, 020h
dec ecx
jne short loc_4eea66
loc_4eea7c:
ret 4
db 090h
.text ends
end
