.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_803b90
public loc_803bb0
.text segment byte public use32 'CODE'
sub_803b90:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 010h]
imul eax, dword ptr [ecx + 8]
mov ecx, dword ptr [ecx + 0Ch]
add eax, 01Ch
cmp ecx, 8
jg short loc_803bb0
mov edx, 1
shl edx, cl
lea eax, [eax + edx*4]
loc_803bb0:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
