.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPlayerCommand__ctor:near
extern __vt__CEventPlayerCommandToGroupGather:byte
public CEventPlayerCommandToGroupGather__ctor
.text segment byte public use32 'CODE'
CEventPlayerCommandToGroupGather__ctor:
mov eax, dword ptr [esp + 4]
push esi
push eax
push 2
mov esi, ecx
call near ptr CEventPlayerCommand__ctor
mov dword ptr [esi], offset __vt__CEventPlayerCommandToGroupGather
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
