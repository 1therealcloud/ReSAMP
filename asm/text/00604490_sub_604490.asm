.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CDecision10SetDefaultEv:near
public sub_604490
.text segment byte public use32 'CODE'
sub_604490:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
imul eax, eax, 029h
mov edx, dword ptr [ecx + edx*4 + 0C034h]
add edx, eax
imul edx, edx, 03Ch
lea ecx, [edx + ecx*1 + 4]
call near ptr _ZN9CDecision10SetDefaultEv
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
