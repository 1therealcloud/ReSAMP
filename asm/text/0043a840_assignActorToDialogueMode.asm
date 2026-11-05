.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern unk_9691c8:byte
extern unk_9691cc:byte
extern unk_9691d0:byte
public _assignActorToDialogueMode
.text segment byte public use32 'CODE'
_assignActorToDialogueMode:
mov ecx, dword ptr [esp + 4]
push offset unk_9691cc
mov dword ptr ds:[unk_9691cc], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov dword ptr ds:[unk_9691c8], 0
mov byte ptr ds:[unk_9691d0], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
