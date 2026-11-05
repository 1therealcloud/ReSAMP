.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline20m_EnvMapLightingMultE_:byte
public _sub_5D5AA0
.text segment byte public use32 'CODE'
_sub_5D5AA0:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_ZN24CCustomCarEnvMapPipeline20m_EnvMapLightingMultE_], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
