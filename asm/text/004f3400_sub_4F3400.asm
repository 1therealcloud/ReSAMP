.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4F3400
public loc_4f340a
.text segment byte public use32 'CODE'
_sub_4F3400:
cmp dword ptr [ecx + 018h], 010h
jb short loc_4f340a
mov eax, dword ptr [ecx + 4]
ret
loc_4f340a:
lea eax, [ecx + 4]
ret
db 090h,090h
.text ends
end
