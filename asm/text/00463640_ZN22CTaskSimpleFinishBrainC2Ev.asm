.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZTV22CTaskSimpleFinishBrain:byte
public _ZN22CTaskSimpleFinishBrainC2Ev
.text segment byte public use32 'CODE'
_ZN22CTaskSimpleFinishBrainC2Ev:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset _ZTV22CTaskSimpleFinishBrain
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
