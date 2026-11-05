.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPlayerCommand__dtor:near
extern __vt__CEventPlayerCommandToGroup:byte
public CEventPlayerCommandToGroup__dtor
.text segment byte public use32 'CODE'
CEventPlayerCommandToGroup__dtor:
mov dword ptr [ecx], offset __vt__CEventPlayerCommandToGroup
jmp near ptr CEventPlayerCommand__dtor
db 090h,090h,090h,090h,090h
.text ends
end
