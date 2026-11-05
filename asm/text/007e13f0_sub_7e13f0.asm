.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e1280:near
public sub_7e13f0
.text segment byte public use32 'CODE'
sub_7e13f0:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
push eax
push ecx
push 0Fh
push edx
call near ptr sub_7e1280
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
