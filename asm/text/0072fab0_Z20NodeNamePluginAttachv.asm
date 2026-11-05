.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21RwFrameRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z27RwFrameRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE:near
extern _nodeNamePluginOffset:byte
extern _pl253F2FE_construct:near
extern _pl253F2FE_copy:near
extern _pl253F2FE_destruct:near
extern _pl253F2FE_getSize:near
extern _pl253F2FE_read:near
extern _pl253F2FE_write:near
public _Z20NodeNamePluginAttachv
.text segment byte public use32 'CODE'
_Z20NodeNamePluginAttachv:
push offset _pl253F2FE_copy
push offset _pl253F2FE_destruct
push offset _pl253F2FE_construct
push 0253F2FEh
push 018h
call near ptr _Z21RwFrameRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
push offset _pl253F2FE_getSize
push offset _pl253F2FE_write
push offset _pl253F2FE_read
push 0253F2FEh
mov dword ptr ds:[_nodeNamePluginOffset], eax
call near ptr _Z27RwFrameRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE
mov ecx, dword ptr ds:[_nodeNamePluginOffset]
xor eax, eax
add esp, 024h
cmp ecx, -1
setne al
ret
db 090h,090h,090h,090h,090h
.text ends
end
