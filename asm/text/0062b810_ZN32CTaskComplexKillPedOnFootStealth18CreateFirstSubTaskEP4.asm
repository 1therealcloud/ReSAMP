.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CTaskComplexKillPedOnFoot18CreateFirstSubTaskEP4CPed:near
extern _ZN4CPed3SayEtjfhhh:near
public _ZN32CTaskComplexKillPedOnFootStealth18CreateFirstSubTaskEP4CPed
.text segment byte public use32 'CODE'
_ZN32CTaskComplexKillPedOnFootStealth18CreateFirstSubTaskEP4CPed:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push 0
push 0
push 0
push 03F800000h
push 0
mov esi, ecx
push 0CDh
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
push edi
mov ecx, esi
call near ptr _ZN25CTaskComplexKillPedOnFoot18CreateFirstSubTaskEP4CPed
pop edi
pop esi
ret 4
db 090h,090h
.text ends
end
