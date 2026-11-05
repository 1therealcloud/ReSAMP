.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN29CTaskComplexFollowPatrolRoute8SetRouteERK12CPatrolRouteffb:near
public _sub_6714F0
.text segment byte public use32 'CODE'
_sub_6714F0:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr _ZN29CTaskComplexFollowPatrolRoute8SetRouteERK12CPatrolRouteffb
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
