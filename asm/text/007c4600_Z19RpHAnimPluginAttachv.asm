.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _HAnimClose:near
extern _HAnimConstructor:near
extern _HAnimCopy:near
extern _HAnimDestructor:near
extern _HAnimOpen:near
extern _HAnimRead:near
extern _HAnimSize:near
extern _HAnimWrite:near
extern _Z21RwFrameRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z22RwEngineRegisterPluginijPFPvS_iiES1_:near
extern _Z27RwFrameRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE:near
extern unk_c9b8c8:byte
public _Z19RpHAnimPluginAttachv
public loc_7c466c
.text segment byte public use32 'CODE'
_Z19RpHAnimPluginAttachv:
push offset _HAnimClose
push offset _HAnimOpen
push 011Eh
push 0
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
add esp, 010h
test eax, eax
jl short loc_7c466c
push offset _HAnimCopy
push offset _HAnimDestructor
push offset _HAnimConstructor
push 011Eh
push 8
call near ptr _Z21RwFrameRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
push offset _HAnimSize
push offset _HAnimWrite
push offset _HAnimRead
push 011Eh
mov dword ptr ds:[unk_c9b8c8], eax
call near ptr _Z27RwFrameRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE
add esp, 024h
test eax, eax
jl short loc_7c466c
mov eax, dword ptr ds:[unk_c9b8c8]
test eax, eax
jl short loc_7c466c
mov eax, 1
ret
loc_7c466c:
xor eax, eax
ret
db 090h
.text ends
end
