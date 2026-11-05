.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpWorldRegisterPlugin:near
extern _RpWorldRegisterPluginStream:near
extern _RpWorldSectorRegisterPlugin:near
extern _RpWorldSectorRegisterPluginStream:near
extern _WorldCopyAtomicExt:near
extern _WorldCopyCameraExt:near
extern _WorldCopyClumpExt:near
extern _WorldCopyLightExt:near
extern _WorldDeInitAtomicExt:near
extern _WorldDeInitCameraExt:near
extern _WorldDeInitClumpExt:near
extern _WorldDeInitLightExt:near
extern _WorldInitAtomicExt:near
extern _WorldInitCameraExt:near
extern _WorldInitClumpExt:near
extern _WorldInitLightExt:near
extern _WorldObjectClose:near
extern _WorldObjectOpen:near
extern _Z21RpClumpRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z21RpLightRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z22RpAtomicRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z22RwCameraRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z22RwEngineRegisterPluginijPFPvS_iiES1_:near
extern _Z24RpGeometryRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z24RpMaterialRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z28RpAtomicRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE:near
extern _Z30RpGeometryRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE:near
extern _Z30RpMaterialRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE:near
extern __rpReadAtomicRights:near
extern __rpReadMaterialRights:near
extern __rpReadSectRights:near
extern __rpReadWorldRights:near
extern __rpSizeAtomicRights:near
extern __rpSizeMaterialRights:near
extern __rpSizeSectRights:near
extern __rpSizeWorldRights:near
extern __rpWorldPipeAttach:near
extern __rpWriteAtomicRights:near
extern __rpWriteMaterialRights:near
extern __rpWriteSectRights:near
extern __rpWriteWorldRights:near
extern _readGeometryMesh:near
extern _readGeometryNative:near
extern _readSectorMesh:near
extern _readWorldSectorNative:near
extern _sizeGeometryMesh:near
extern _sizeGeometryNative:near
extern _sizeSectorMesh:near
extern _sizeWorldSectorNative:near
extern _writeGeometryMesh:near
extern _writeGeometryNative:near
extern _writeSectorMesh:near
extern _writeWorldSectorNative:near
extern unk_c925a4:byte
extern unk_c925a8:byte
extern unk_c925ac:byte
extern unk_c925b0:byte
public _Z29_rpWorldObjRegisterExtensionsv
public loc_750269
.text segment byte public use32 'CODE'
_Z29_rpWorldObjRegisterExtensionsv:
push esi
push offset _WorldObjectClose
push offset _WorldObjectOpen
push 0509h
push 0Ch
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
push offset _WorldCopyCameraExt
push offset _WorldDeInitCameraExt
push offset _WorldInitCameraExt
push 0509h
push 01Ch
mov esi, eax
call near ptr _Z22RwCameraRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
push offset _WorldCopyAtomicExt
push offset _WorldDeInitAtomicExt
push offset _WorldInitAtomicExt
push 0509h
push 8
mov dword ptr ds:[unk_c925a4], eax
or esi, eax
call near ptr _Z22RpAtomicRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
push offset _WorldCopyClumpExt
push offset _WorldDeInitClumpExt
push offset _WorldInitClumpExt
push 0509h
push 8
mov dword ptr ds:[unk_c925a8], eax
or esi, eax
call near ptr _Z21RpClumpRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
add esp, 04Ch
mov dword ptr ds:[unk_c925ac], eax
or esi, eax
push offset _WorldCopyLightExt
push offset _WorldDeInitLightExt
push offset _WorldInitLightExt
push 0509h
push 8
call near ptr _Z21RpLightRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
push 0
push 0
push 0
push 050Eh
push 0
mov dword ptr ds:[unk_c925b0], eax
or esi, eax
call near ptr _Z24RpGeometryRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
push 0
push 0
push 0
push 050Eh
push 0
or esi, eax
call near ptr _RpWorldSectorRegisterPlugin
push offset _sizeGeometryMesh
push offset _writeGeometryMesh
push offset _readGeometryMesh
push 050Eh
or esi, eax
call near ptr _Z30RpGeometryRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE
add esp, 04Ch
or esi, eax
push offset _sizeSectorMesh
push offset _writeSectorMesh
push offset _readSectorMesh
push 050Eh
call near ptr _RpWorldSectorRegisterPluginStream
push 0
push 0
push 0
push 0510h
push 0
or esi, eax
call near ptr _Z24RpGeometryRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
push 0
push 0
push 0
push 0510h
push 0
or esi, eax
call near ptr _RpWorldSectorRegisterPlugin
or esi, eax
push offset _sizeGeometryNative
push offset _writeGeometryNative
push offset _readGeometryNative
push 0510h
call near ptr _Z30RpGeometryRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE
add esp, 048h
or esi, eax
push offset _sizeWorldSectorNative
push offset _writeWorldSectorNative
push offset _readWorldSectorNative
push 0510h
call near ptr _RpWorldSectorRegisterPluginStream
push 0
push 0
push 0
push 01Fh
push 0
or esi, eax
call near ptr _Z22RpAtomicRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
push offset __rpSizeAtomicRights
push offset __rpWriteAtomicRights
push offset __rpReadAtomicRights
push 01Fh
or esi, eax
call near ptr _Z28RpAtomicRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE
push 0
push 0
push 0
push 01Fh
push 0
or esi, eax
call near ptr _RpWorldRegisterPlugin
add esp, 048h
or esi, eax
push offset __rpSizeWorldRights
push offset __rpWriteWorldRights
push offset __rpReadWorldRights
push 01Fh
call near ptr _RpWorldRegisterPluginStream
push 0
push 0
push 0
push 01Fh
push 0
or esi, eax
call near ptr _RpWorldSectorRegisterPlugin
push offset __rpSizeSectRights
push offset __rpWriteSectRights
push offset __rpReadSectRights
push 01Fh
or esi, eax
call near ptr _RpWorldSectorRegisterPluginStream
push 0
push 0
push 0
push 01Fh
push 0
or esi, eax
call near ptr _Z24RpMaterialRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
add esp, 048h
or esi, eax
push offset __rpSizeMaterialRights
push offset __rpWriteMaterialRights
push offset __rpReadMaterialRights
push 01Fh
call near ptr _Z30RpMaterialRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE
add esp, 010h
or eax, esi
pop esi
jge short loc_750269
xor eax, eax
ret
loc_750269:
call near ptr __rpWorldPipeAttach
neg eax
sbb eax, eax
neg eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
