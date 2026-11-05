.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPedCollisionWithPed__dtor:near
extern __vt__CEventPlayerCollisionWithPed:byte
public CEventPlayerCollisionWithPed__dtor
.text segment byte public use32 'CODE'
CEventPlayerCollisionWithPed__dtor:
mov dword ptr [ecx], offset __vt__CEventPlayerCollisionWithPed
jmp near ptr CEventPedCollisionWithPed__dtor
db 090h,090h,090h,090h,090h
.text ends
end
