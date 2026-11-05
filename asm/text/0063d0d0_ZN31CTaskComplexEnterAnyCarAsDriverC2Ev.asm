.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZTV31CTaskComplexEnterAnyCarAsDriver:byte
public _ZN31CTaskComplexEnterAnyCarAsDriverC2Ev
.text segment byte public use32 'CODE'
_ZN31CTaskComplexEnterAnyCarAsDriverC2Ev:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset _ZTV31CTaskComplexEnterAnyCarAsDriver
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
