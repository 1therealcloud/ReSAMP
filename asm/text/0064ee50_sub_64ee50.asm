.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6d1e20:near
public sub_64ee50
.text segment byte public use32 'CODE'
sub_64ee50:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 4]
push eax
call near ptr sub_6d1e20
test al, al
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
