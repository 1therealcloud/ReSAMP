.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE:byte
public _ZN24CCustomCarEnvMapPipeline25pluginEnvMatConstructorCBEPvii
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline25pluginEnvMatConstructorCBEPvii:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + ecx*1], offset _ZN24CCustomCarEnvMapPipeline21fakeEnvMapPipeMatDataE
ret
.text ends
end
