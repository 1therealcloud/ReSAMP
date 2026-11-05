.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CCustomCarEnvMapPipeline20CustomPipeInstanceCBEPvP22RxD3D9MeshInstanceDataii
public loc_5d84b1
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline20CustomPipeInstanceCBEPvP22RxD3D9MeshInstanceDataii:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_5d84b1
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
push 1
add ecx, 018h
push ecx
push edx
call eax
add esp, 0Ch
test eax, eax
jne short loc_5d84b1
ret
loc_5d84b1:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
