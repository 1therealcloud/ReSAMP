.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCollisionPlugin__ms_currentModel:byte
public _ZN16CCollisionPlugin12SetModelInfoEP15CClumpModelInfo
.text segment byte public use32 'CODE'
_ZN16CCollisionPlugin12SetModelInfoEP15CClumpModelInfo:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[CCollisionPlugin__ms_currentModel], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
