.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _free:near
public sub_7deb60
public loc_7deb71
.text segment byte public use32 'CODE'
sub_7deb60:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7deb71
mov dword ptr [esp + 4], eax
jmp near ptr _free
loc_7deb71:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
