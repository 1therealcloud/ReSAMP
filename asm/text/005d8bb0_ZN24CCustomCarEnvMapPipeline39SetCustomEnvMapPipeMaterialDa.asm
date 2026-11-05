.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CCustomCarEnvMapPipeline39SetCustomEnvMapPipeMaterialDataDefaultsEP28CustomEnvMapPipeMaterialData
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline39SetCustomEnvMapPipeMaterialDataDefaultsEP28CustomEnvMapPipeMaterialData:
mov eax, dword ptr [esp + 4]
mov cl, 8
mov byte ptr [eax], cl
mov byte ptr [eax + 1], cl
mov byte ptr [eax + 2], cl
mov byte ptr [eax + 3], cl
xor ecx, ecx
mov byte ptr [eax + 4], 0FFh
mov dword ptr [eax + 8], ecx
mov word ptr [eax + 6], cx
ret
db 090h
.text ends
end
