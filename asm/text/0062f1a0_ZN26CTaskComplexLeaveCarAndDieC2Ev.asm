.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZTV26CTaskComplexLeaveCarAndDie:byte
public _ZN26CTaskComplexLeaveCarAndDieC2Ev
.text segment byte public use32 'CODE'
_ZN26CTaskComplexLeaveCarAndDieC2Ev:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 4]
push esi
push 1
push 0
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
push eax
push ecx
push edx
mov ecx, esi
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov dword ptr [esi], offset _ZTV26CTaskComplexLeaveCarAndDie
mov byte ptr [esi + 01Ah], 1
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h
.text ends
end
