.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE:byte
extern fZero:byte
extern unk_858c48:byte
public _ZN24CCustomCarEnvMapPipeline14GetFxEnvScaleXEP10RpMaterial
public loc_5d8a28
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline14GetFxEnvScaleXEP10RpMaterial:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
jne short loc_5d8a28
fld dword ptr ds:[fZero]
ret
loc_5d8a28:
movsx edx, byte ptr [eax]
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c48]
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
