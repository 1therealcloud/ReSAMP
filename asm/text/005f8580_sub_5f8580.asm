.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f7540:near
public sub_5f8580
.text segment byte public use32 'CODE'
sub_5f8580:
mov edx, dword ptr [esp + 8]
push 0
push -1
lea eax, [ecx + 01ECh]
push eax
mov eax, dword ptr [esp + 010h]
push edx
push eax
call near ptr sub_5f7540
ret 8
db 090h,090h,090h
.text ends
end
