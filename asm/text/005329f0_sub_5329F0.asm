.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld23ms_listMovingEntityPtrsE:byte
public _sub_5329F0
.text segment byte public use32 'CODE'
_sub_5329F0:
mov eax, offset _ZN6CWorld23ms_listMovingEntityPtrsE
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
