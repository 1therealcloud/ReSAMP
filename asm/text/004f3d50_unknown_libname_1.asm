.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_1
public loc_4f3d5a
.text segment byte public use32 'CODE'
unknown_libname_1:
cmp dword ptr [ecx + 024h], 010h
jb short loc_4f3d5a
mov eax, dword ptr [ecx + 010h]
ret
loc_4f3d5a:
lea eax, [ecx + 010h]
ret
db 090h,090h
.text ends
end
