.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CCustomCarEnvMapPipeline25pluginEnvAtmConstructorCBEPvii
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline25pluginEnvAtmConstructorCBEPvii:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + ecx*1], 0
ret
.text ends
end
