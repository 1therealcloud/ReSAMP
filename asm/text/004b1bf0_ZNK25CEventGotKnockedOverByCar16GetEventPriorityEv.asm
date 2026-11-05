.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85adbc:byte
public _ZNK25CEventGotKnockedOverByCar16GetEventPriorityEv
.text segment byte public use32 'CODE'
_ZNK25CEventGotKnockedOverByCar16GetEventPriorityEv:
fld dword ptr ds:[unk_85adbc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
