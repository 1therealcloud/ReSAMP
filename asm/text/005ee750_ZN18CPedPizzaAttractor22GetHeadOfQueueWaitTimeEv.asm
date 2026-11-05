.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86c468:byte
public _ZN18CPedPizzaAttractor22GetHeadOfQueueWaitTimeEv
.text segment byte public use32 'CODE'
_ZN18CPedPizzaAttractor22GetHeadOfQueueWaitTimeEv:
fld dword ptr ds:[unk_86c468]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
