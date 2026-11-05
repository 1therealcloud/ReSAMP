.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z19TxdParentDestructorPvii:near
extern _Z20TxdParentConstructorPvii:near
extern _Z24TxdParentCopyConstructorPvPKvii:near
extern _Z29RwTexDictionaryRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _pl253F2F5_TK:byte
public _ZN9CTxdStore12PluginAttachEv
.text segment byte public use32 'CODE'
_ZN9CTxdStore12PluginAttachEv:
push offset _Z24TxdParentCopyConstructorPvPKvii
push offset _Z19TxdParentDestructorPvii
push offset _Z20TxdParentConstructorPvii
push 0253F2F5h
push 4
call near ptr _Z29RwTexDictionaryRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
xor ecx, ecx
add esp, 014h
cmp eax, -1
setne cl
mov dword ptr ds:[_pl253F2F5_TK], eax
mov al, cl
ret
db 090h,090h
.text ends
end
