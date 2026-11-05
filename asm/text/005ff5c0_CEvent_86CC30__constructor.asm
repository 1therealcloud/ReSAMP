.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CEventEditableResponseC2Ev:near
extern _vmt_CEvent_86CC30:byte
public _CEvent_86CC30__constructor
.text segment byte public use32 'CODE'
_CEvent_86CC30__constructor:
push esi
mov esi, ecx
call near ptr _ZN22CEventEditableResponseC2Ev
mov dword ptr [esi], offset _vmt_CEvent_86CC30
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
