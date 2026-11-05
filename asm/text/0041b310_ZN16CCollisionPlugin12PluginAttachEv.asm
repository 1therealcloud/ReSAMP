.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCollisionPlugin__getSize:near
extern CCollisionPlugin__read:near
extern CCollisionPlugin__write:near
extern _RpClumpRegisterPluginStream:near
extern _Z21RpClumpRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z24ClumpCollisionDestructorPvii:near
extern _Z25ClumpCollisionConstructorPvii:near
extern _Z29ClumpCollisionCopyConstructorPvPKvii:near
extern _plugin_253F2FA_TK:byte
public _ZN16CCollisionPlugin12PluginAttachEv
.text segment byte public use32 'CODE'
_ZN16CCollisionPlugin12PluginAttachEv:
push offset _Z29ClumpCollisionCopyConstructorPvPKvii
push offset _Z24ClumpCollisionDestructorPvii
push offset _Z25ClumpCollisionConstructorPvii
push 0253F2FAh
push 0
call near ptr _Z21RpClumpRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
push offset CCollisionPlugin__getSize
push offset CCollisionPlugin__write
push offset CCollisionPlugin__read
push 0253F2FAh
mov dword ptr ds:[_plugin_253F2FA_TK], eax
call near ptr _RpClumpRegisterPluginStream
add esp, 024h
mov al, 1
ret
db 090h
.text ends
end
