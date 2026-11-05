.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline20m_EnvMapLightingMultE_:byte
public _ZN14CCarFXRenderer20SetFxEnvMapLightMultEf
.text segment byte public use32 'CODE'
_ZN14CCarFXRenderer20SetFxEnvMapLightMultEf:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_ZN24CCustomCarEnvMapPipeline20m_EnvMapLightingMultE_], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
