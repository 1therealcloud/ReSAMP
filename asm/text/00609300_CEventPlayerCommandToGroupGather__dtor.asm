.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPlayerCommand__dtor:near
extern __vt__CEventPlayerCommandToGroupGather:byte
public CEventPlayerCommandToGroupGather__dtor
.text segment byte public use32 'CODE'
CEventPlayerCommandToGroupGather__dtor:
mov dword ptr [ecx], offset __vt__CEventPlayerCommandToGroupGather
jmp near ptr CEventPlayerCommand__dtor
db 090h,090h,090h,090h,090h
.text ends
end
