.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6b7130
public loc_6b7141
.text segment byte public use32 'CODE'
sub_6b7130:
test byte ptr [ecx + 03DBh], 3
je short loc_6b7141
mov eax, dword ptr [ecx]
jmp dword ptr [eax + 0D8h]
loc_6b7141:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
