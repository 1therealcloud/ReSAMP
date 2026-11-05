.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE:near
extern _engineTKList:byte
public _Z22RwEngineRegisterPluginijPFPvS_iiES1_
.text segment byte public use32 'CODE'
_Z22RwEngineRegisterPluginijPFPvS_iiES1_:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push 0
push eax
mov eax, dword ptr [esp + 0Ch]
push ecx
push edx
push eax
push offset _engineTKList
call near ptr _Z26_rwPluginRegistryAddPluginP16RwPluginRegistryijPFPvS1_iiES3_PFS1_S1_PKviiE
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
