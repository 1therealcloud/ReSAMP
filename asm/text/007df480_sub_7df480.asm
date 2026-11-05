.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7df4b0:near
public sub_7df480
.text segment byte public use32 'CODE'
sub_7df480:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push eax
mov eax, dword ptr [esp + 8]
push ecx
push 0
push 8
push 0Fh
push 8
push edx
push eax
call near ptr sub_7df4b0
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
