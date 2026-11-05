.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CBuildingC2Ev:near
extern _ZTV17CAnimatedBuilding:byte
public _ZN17CAnimatedBuildingC2Ev
.text segment byte public use32 'CODE'
_ZN17CAnimatedBuildingC2Ev:
push esi
mov esi, ecx
call near ptr _ZN9CBuildingC2Ev
mov dword ptr [esi], offset _ZTV17CAnimatedBuilding
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
