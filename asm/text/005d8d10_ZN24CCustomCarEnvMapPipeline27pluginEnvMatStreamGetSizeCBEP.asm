.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CCustomCarEnvMapPipeline27pluginEnvMatStreamGetSizeCBEPKvii
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline27pluginEnvMatStreamGetSizeCBEPKvii:
mov eax, dword ptr [esp + 4]
neg eax
sbb eax, eax
and eax, 018h
ret
db 090h,090h,090h,090h
.text ends
end
