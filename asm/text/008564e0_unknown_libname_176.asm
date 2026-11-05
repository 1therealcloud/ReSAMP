.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CPtrListDoubleLink5FlushEv:near
extern _ZN6CWorld23ms_listMovingEntityPtrsE:byte
public unknown_libname_176
.text segment byte public use32 'CODE'
unknown_libname_176:
mov ecx, offset _ZN6CWorld23ms_listMovingEntityPtrsE
jmp near ptr _ZN18CPtrListDoubleLink5FlushEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
