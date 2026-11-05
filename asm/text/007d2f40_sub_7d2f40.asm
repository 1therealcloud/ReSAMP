.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7dea80:near
extern sub_7deb60:near
public sub_7d2f40
.text segment byte public use32 'CODE'
sub_7d2f40:
mov eax, dword ptr [esp + 4]
push edi
push eax
call near ptr sub_7deb60
push 2
call near ptr sub_7dea80
mov edi, eax
xor eax, eax
mov ecx, 048h
add esp, 8
rep stosd
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
