.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z19BreakableDestructorPvii:near
extern _Z19BreakableStreamReadP8RwStreamiPvi:near
extern _Z20BreakableConstructorPvii:near
extern _Z20BreakableStreamWriteP8RwStreamiPKvii:near
extern _Z22BreakableStreamGetSizePKvii:near
extern _Z24RpGeometryRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z30RpGeometryRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE:near
extern g_BreakablePlugin:byte
public _Z21BreakablePluginAttachv
public loc_59d158
public loc_59d15d
.text segment byte public use32 'CODE'
_Z21BreakablePluginAttachv:
push 0
push offset _Z19BreakableDestructorPvii
push offset _Z20BreakableConstructorPvii
push 0253F2FDh
push 4
call near ptr _Z24RpGeometryRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
add esp, 014h
cmp eax, -1
mov dword ptr ds:[g_BreakablePlugin], eax
je short loc_59d15d
push offset _Z22BreakableStreamGetSizePKvii
push offset _Z20BreakableStreamWriteP8RwStreamiPKvii
push offset _Z19BreakableStreamReadP8RwStreamiPvi
push 0253F2FDh
call near ptr _Z30RpGeometryRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE
add esp, 010h
test eax, eax
jge short loc_59d158
or eax, 0FFFFFFFFh
xor ecx, ecx
cmp eax, -1
setne cl
mov dword ptr ds:[g_BreakablePlugin], eax
mov eax, ecx
ret
loc_59d158:
mov eax, dword ptr ds:[g_BreakablePlugin]
loc_59d15d:
xor ecx, ecx
cmp eax, -1
setne cl
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
