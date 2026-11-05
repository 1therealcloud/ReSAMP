.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_559540
public loc_55955b
.text segment byte public use32 'CODE'
sub_559540:
mov ecx, dword ptr [esp + 4]
xor eax, eax
cmp ecx, 03Bh
jle short loc_55955b
add ecx, -03Ch
mov eax, 088888889h
mul ecx
mov eax, edx
shr eax, 5
inc eax
loc_55955b:
ret
db 090h,090h,090h,090h
.text ends
end
