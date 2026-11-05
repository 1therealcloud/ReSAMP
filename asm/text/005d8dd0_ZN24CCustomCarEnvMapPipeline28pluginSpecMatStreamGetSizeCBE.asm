.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE:byte
public _ZN24CCustomCarEnvMapPipeline28pluginSpecMatStreamGetSizeCBEPKvii
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline28pluginSpecMatStreamGetSizeCBEPKvii:
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE]
xor eax, eax
cmp ecx, -1
sete al
dec eax
and eax, 01Dh
dec eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
