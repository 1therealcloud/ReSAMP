.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MaxMultisamplingLevels:byte
public _RwD3D9EngineGetMaxMultiSamplingLevels
.text segment byte public use32 'CODE'
_RwD3D9EngineGetMaxMultiSamplingLevels:
mov eax, dword ptr ds:[_MaxMultisamplingLevels]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
