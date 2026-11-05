.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6544f0:near
extern sub_656bb0:near
public _sub_657B80
public loc_657b91
.text segment byte public use32 'CODE'
_sub_657B80:
mov eax, dword ptr [ecx + 01Ch]
test byte ptr [eax + 0429h], 4
je short loc_657b91
jmp near ptr sub_656bb0
loc_657b91:
jmp near ptr sub_6544f0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
