.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _free:near
public sub_7deca0
public loc_7decb7
.text segment byte public use32 'CODE'
sub_7deca0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7decb7
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7decb7
push eax
call near ptr _free
pop ecx
loc_7decb7:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
