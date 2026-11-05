.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed19SetPedPositionInCarEv:near
public CTask_86ED98__m20
public loc_646ac0
.text segment byte public use32 'CODE'
CTask_86ED98__m20:
mov eax, dword ptr [ecx + 8]
test eax, eax
je short loc_646ac0
mov ecx, dword ptr [esp + 4]
call near ptr _ZN4CPed19SetPedPositionInCarEv
loc_646ac0:
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
