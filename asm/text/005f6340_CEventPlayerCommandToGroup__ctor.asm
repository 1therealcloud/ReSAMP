.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPlayerCommand__ctor:near
extern __vt__CEventPlayerCommandToGroup:byte
public CEventPlayerCommandToGroup__ctor
.text segment byte public use32 'CODE'
CEventPlayerCommandToGroup__ctor:
mov eax, dword ptr [esp + 4]
push esi
push eax
push 0
mov esi, ecx
call near ptr CEventPlayerCommand__ctor
mov dword ptr [esi], offset __vt__CEventPlayerCommandToGroup
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
