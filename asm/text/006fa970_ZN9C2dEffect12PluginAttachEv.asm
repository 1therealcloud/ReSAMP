.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z24RpGeometryRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z30RpGeometryRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE:near
extern _pl253F2F8_construct:near
extern _pl253F2F8_copy:near
extern _pl253F2F8_destruct:near
extern _pl253F2F8_getSize:near
extern _pl253F2F8_read:near
extern _pl253F2F8_write:near
extern g2dEffectPluginOffset:byte
public _ZN9C2dEffect12PluginAttachEv
.text segment byte public use32 'CODE'
_ZN9C2dEffect12PluginAttachEv:
push offset _pl253F2F8_copy
push offset _pl253F2F8_destruct
push offset _pl253F2F8_construct
push 0253F2F8h
push 4
call near ptr _Z24RpGeometryRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
push offset _pl253F2F8_getSize
push offset _pl253F2F8_write
push offset _pl253F2F8_read
push 0253F2F8h
mov dword ptr ds:[g2dEffectPluginOffset], eax
call near ptr _Z30RpGeometryRegisterPluginStreamjPFP8RwStreamS0_iPviiEPFS0_S0_iPKviiEPFiS5_iiE
mov ecx, dword ptr ds:[g2dEffectPluginOffset]
xor eax, eax
add esp, 024h
cmp ecx, -1
setne al
ret
db 090h,090h,090h,090h,090h
.text ends
end
