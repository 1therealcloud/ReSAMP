.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4f1230:near
public sub_4d8f10
.text segment byte public use32 'CODE'
sub_4d8f10:
mov eax, dword ptr [esp + 010h]
mov byte ptr [ecx + 01010h], al
mov dword ptr [esp + 010h], eax
add ecx, 0E14h
jmp near ptr sub_4f1230
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
