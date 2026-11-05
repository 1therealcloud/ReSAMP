.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c87b74:byte
public _sub_72F530
.text segment byte public use32 'CODE'
_sub_72F530:
mov eax, dword ptr ds:[unk_c87b74]
mov eax, dword ptr [eax]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
