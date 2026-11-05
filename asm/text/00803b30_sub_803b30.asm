.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE:near
extern unk_8e2670:byte
public sub_803b30
.text segment byte public use32 'CODE'
sub_803b30:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
push eax
mov eax, dword ptr [esp + 0Ch]
push ecx
mov ecx, dword ptr [esp + 0Ch]
push edx
push eax
push ecx
push offset unk_8e2670
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
