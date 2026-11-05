.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTask_86DFC4:byte
public _ZN49CTaskComplexObserveTrafficLightsAndAchieveHeadingC2Eif
.text segment byte public use32 'CODE'
_ZN49CTaskComplexObserveTrafficLightsAndAchieveHeadingC2Eif:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi], offset __vt__CTask_86DFC4
mov dword ptr [esi + 010h], ecx
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
