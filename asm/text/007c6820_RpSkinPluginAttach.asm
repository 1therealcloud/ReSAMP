.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicSetStreamAlwaysCallBack:near
extern _RpAtomicSetStreamRightsCallBack:near
extern _SkinAtomicAlways:near
extern _SkinAtomicConstructor:near
extern _SkinAtomicCopy:near
extern _SkinAtomicDestructor:near
extern _SkinAtomicGetSize:near
extern _SkinAtomicRead:near
extern _SkinAtomicRights:near
extern _SkinAtomicWrite:near
extern _SkinClose:near
extern _SkinGeometryConstructor:near
extern _SkinGeometryCopy:near
extern _SkinGeometryDestructor:near
extern _SkinGeometryRead:near
extern _SkinGeometrySize:near
extern _SkinGeometryWrite:near
extern _SkinOpen:near
extern _Z22RpAtomicRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z22RwEngineRegisterPluginijPFPvS_iiES1_:near
extern _Z24RpGeometryRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z28RpAtomicRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE:near
extern _Z30RpGeometryRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE:near
extern unk_c978a0:byte
extern unk_c978a4:byte
extern unk_c978a8:byte
public RpSkinPluginAttach
.text segment byte public use32 'CODE'
RpSkinPluginAttach:
push offset _SkinClose
push offset _SkinOpen
push 0116h
push 0
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
push offset _SkinAtomicCopy
push offset _SkinAtomicDestructor
push offset _SkinAtomicConstructor
push 0116h
push 4
mov dword ptr ds:[unk_c978a0], eax
call near ptr _Z22RpAtomicRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
push offset _SkinAtomicGetSize
push offset _SkinAtomicWrite
push offset _SkinAtomicRead
push 0116h
mov dword ptr ds:[unk_c978a4], eax
call near ptr _Z28RpAtomicRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE
push offset _SkinAtomicAlways
push 0116h
call near ptr _RpAtomicSetStreamAlwaysCallBack
push offset _SkinAtomicRights
push 0116h
call near ptr _RpAtomicSetStreamRightsCallBack
add esp, 044h
push offset _SkinGeometryCopy
push offset _SkinGeometryDestructor
push offset _SkinGeometryConstructor
push 0116h
push 4
call near ptr _Z24RpGeometryRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
push offset _SkinGeometrySize
push offset _SkinGeometryWrite
push offset _SkinGeometryRead
push 0116h
mov dword ptr ds:[unk_c978a8], eax
call near ptr _Z30RpGeometryRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE
add esp, 024h
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
