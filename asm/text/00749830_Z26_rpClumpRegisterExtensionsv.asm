.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ClumpDeInitCameraExt:near
extern _ClumpDeInitLightExt:near
extern _ClumpInitCameraEx:near
extern _ClumpInitLightExt:near
extern _Z21RpLightRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _Z22RwCameraRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern unk_c924d8:byte
extern unk_c924dc:byte
public _Z26_rpClumpRegisterExtensionsv
public loc_749854
.text segment byte public use32 'CODE'
_Z26_rpClumpRegisterExtensionsv:
push 0
push offset _ClumpDeInitCameraExt
push offset _ClumpInitCameraEx
push 010h
push 0Ch
call near ptr _Z22RwCameraRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
add esp, 014h
mov dword ptr ds:[unk_c924d8], eax
test eax, eax
jge short loc_749854
xor eax, eax
ret
loc_749854:
push 0
push offset _ClumpDeInitLightExt
push offset _ClumpInitLightExt
push 010h
push 0Ch
call near ptr _Z21RpLightRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
add esp, 014h
xor ecx, ecx
test eax, eax
setge cl
mov dword ptr ds:[unk_c924dc], eax
mov eax, ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
