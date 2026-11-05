.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z22RpAtomicRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z28RpAtomicRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE:near
extern _pl253F2F3_Offset:byte
extern _pl253F2F3_construct:near
extern _pl253F2F3_copy:near
extern _pl253F2F3_getSize:near
extern _plugin_253F2F3_read:near
public _Z20PipelinePluginAttachv
public loc_72fc25
public loc_72fc2a
.text segment byte public use32 'CODE'
_Z20PipelinePluginAttachv:
push offset _pl253F2F3_copy
push 0
push offset _pl253F2F3_construct
push 0253F2F3h
push 4
call near ptr _Z22RpAtomicRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
add esp, 014h
cmp eax, -1
mov dword ptr ds:[_pl253F2F3_Offset], eax
je short loc_72fc2a
push offset _pl253F2F3_getSize
push 0
push offset _plugin_253F2F3_read
push 0253F2F3h
call near ptr _Z28RpAtomicRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE
add esp, 010h
test eax, eax
jge short loc_72fc25
or eax, 0FFFFFFFFh
xor ecx, ecx
cmp eax, -1
setne cl
mov dword ptr ds:[_pl253F2F3_Offset], eax
mov eax, ecx
ret
loc_72fc25:
mov eax, dword ptr ds:[_pl253F2F3_Offset]
loc_72fc2a:
xor ecx, ecx
cmp eax, -1
setne cl
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
