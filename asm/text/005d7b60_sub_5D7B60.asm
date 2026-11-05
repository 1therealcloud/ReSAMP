.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CCustomBuildingPipeline17GetFxEnvShininessEP10RpMaterial:near
extern _ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE:byte
extern unk_c9ab74:byte
public _sub_5D7B60
public loc_5d7b91
public loc_5d7ba2
.text segment byte public use32 'CODE'
_sub_5D7B60:
mov eax, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE]
push esi
mov esi, dword ptr [esp + 8]
add eax, esi
push eax
call near ptr _ZN23CCustomBuildingPipeline17GetFxEnvShininessEP10RpMaterial
add esp, 4
test eax, eax
je short loc_5d7ba2
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
jne short loc_5d7b91
test esi, esi
je short loc_5d7b91
mov ecx, dword ptr ds:[unk_c9ab74]
mov edx, dword ptr [ecx + esi*1]
mov ecx, dword ptr [edx + 4]
loc_5d7b91:
mov dword ptr [eax + 8], ecx
mov eax, ecx
test eax, eax
je short loc_5d7ba2
mov byte ptr [eax + 051h], 011h
mov byte ptr [eax + 050h], 2
loc_5d7ba2:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
