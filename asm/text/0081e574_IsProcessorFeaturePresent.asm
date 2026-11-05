.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_IsProcessorFeaturePresent:byte
public IsProcessorFeaturePresent
.text segment byte public use32 'CODE'
IsProcessorFeaturePresent:
jmp dword ptr ds:[__imp_IsProcessorFeaturePresent]
.text ends
end
