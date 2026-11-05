.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpWorldSectorRegisterPlugin:near
extern _Z22RwEngineRegisterPluginijPFPvS_iiES1_:near
extern _Z24RpGeometryRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern __rpD3D9UsageFlagClose:near
extern __rpD3D9UsageFlagConst:near
extern __rpD3D9UsageFlagCopy:near
extern __rpD3D9UsageFlagDest:near
extern __rpD3D9UsageFlagOpen:near
extern unk_c926e8:byte
extern unk_c926ec:byte
public __rpD3D9UsageFlagPluginAttach
public loc_7587f0
public loc_75881a
.text segment byte public use32 'CODE'
__rpD3D9UsageFlagPluginAttach:
push offset __rpD3D9UsageFlagClose
push offset __rpD3D9UsageFlagOpen
push 050Fh
push 0
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
add esp, 010h
test eax, eax
jge short loc_7587f0
xor eax, eax
ret
loc_7587f0:
push offset __rpD3D9UsageFlagCopy
push offset __rpD3D9UsageFlagDest
push offset __rpD3D9UsageFlagConst
push 050Fh
push 4
call near ptr _Z24RpGeometryRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
add esp, 014h
mov dword ptr ds:[unk_c926e8], eax
test eax, eax
jge short loc_75881a
xor eax, eax
ret
loc_75881a:
push offset __rpD3D9UsageFlagCopy
push offset __rpD3D9UsageFlagDest
push offset __rpD3D9UsageFlagConst
push 050Fh
push 4
call near ptr _RpWorldSectorRegisterPlugin
add esp, 014h
xor ecx, ecx
test eax, eax
setge cl
mov dword ptr ds:[unk_c926ec], eax
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
