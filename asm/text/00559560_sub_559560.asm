.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_559560
public loc_559582
public loc_559588
.text segment byte public use32 'CODE'
sub_559560:
mov ecx, dword ptr [esp + 4]
cmp ecx, 03Bh
jle short loc_559582
lea edx, [ecx - 03Ch]
mov eax, 088888889h
mul edx
shr edx, 5
imul edx, edx, 03Ch
mov eax, 0FFFFFFC4h
sub eax, edx
add ecx, eax
loc_559582:
test ecx, ecx
jge short loc_559588
neg ecx
loc_559588:
mov eax, ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
