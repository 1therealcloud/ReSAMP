.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MatFXAtomicConstructor:near
extern _MatFXAtomicCopy:near
extern _MatFXAtomicDestructor:near
extern _MatFXAtomicStreamGetSize:near
extern _MatFXAtomicStreamRead:near
extern _MatFXAtomicStreamWrite:near
extern _MatFXClose:near
extern _MatFXMaterialConstructor:near
extern _MatFXMaterialCopy:near
extern _MatFXMaterialDestructor:near
extern _MatFXMaterialStreamGetSize:near
extern _MatFXMaterialStreamRead:near
extern _MatFXMaterialStreamWrite:near
extern _MatFXOpen:near
extern _MatFXWorldSectorConstructor:near
extern _MatFXWorldSectorCopy:near
extern _MatFXWorldSectorDestructor:near
extern _MatFXWorldSectorStreamGetSize:near
extern _MatFXWorldSectorStreamRead:near
extern _MatFXWorldSectorStreamWrite:near
extern _RpWorldSectorRegisterPlugin:near
extern _RpWorldSectorRegisterPluginStream:near
extern _Z22RpAtomicRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z22RwEngineRegisterPluginijPFPvS_iiES1_:near
extern _Z24RpMaterialRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z28RpAtomicRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE:near
extern _Z30RpMaterialRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE:near
extern unk_c9ab74:byte
extern unk_c9ab84:byte
extern unk_c9ab88:byte
public _Z19RpMatFXPluginAttachv
public loc_810ac0
public loc_810aea
public loc_810b0d
public loc_810b37
public loc_810b5a
public loc_810b84
.text segment byte public use32 'CODE'
_Z19RpMatFXPluginAttachv:
push offset _MatFXClose
push offset _MatFXOpen
push 0120h
push 0
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
add esp, 010h
test eax, eax
jge short loc_810ac0
xor eax, eax
ret
loc_810ac0:
push offset _MatFXMaterialCopy
push offset _MatFXMaterialDestructor
push offset _MatFXMaterialConstructor
push 0120h
push 4
call near ptr _Z24RpMaterialRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
add esp, 014h
mov dword ptr ds:[unk_c9ab74], eax
test eax, eax
jge short loc_810aea
xor eax, eax
ret
loc_810aea:
push offset _MatFXMaterialStreamGetSize
push offset _MatFXMaterialStreamWrite
push offset _MatFXMaterialStreamRead
push 0120h
call near ptr _Z30RpMaterialRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE
add esp, 010h
test eax, eax
jge short loc_810b0d
xor eax, eax
ret
loc_810b0d:
push offset _MatFXAtomicCopy
push offset _MatFXAtomicDestructor
push offset _MatFXAtomicConstructor
push 0120h
push 4
call near ptr _Z22RpAtomicRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
add esp, 014h
mov dword ptr ds:[unk_c9ab84], eax
test eax, eax
jge short loc_810b37
xor eax, eax
ret
loc_810b37:
push offset _MatFXAtomicStreamGetSize
push offset _MatFXAtomicStreamWrite
push offset _MatFXAtomicStreamRead
push 0120h
call near ptr _Z28RpAtomicRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE
add esp, 010h
test eax, eax
jge short loc_810b5a
xor eax, eax
ret
loc_810b5a:
push offset _MatFXWorldSectorCopy
push offset _MatFXWorldSectorDestructor
push offset _MatFXWorldSectorConstructor
push 0120h
push 4
call near ptr _RpWorldSectorRegisterPlugin
add esp, 014h
mov dword ptr ds:[unk_c9ab88], eax
test eax, eax
jge short loc_810b84
xor eax, eax
ret
loc_810b84:
push offset _MatFXWorldSectorStreamGetSize
push offset _MatFXWorldSectorStreamWrite
push offset _MatFXWorldSectorStreamRead
push 0120h
call near ptr _RpWorldSectorRegisterPluginStream
add esp, 010h
xor ecx, ecx
test eax, eax
setge cl
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
