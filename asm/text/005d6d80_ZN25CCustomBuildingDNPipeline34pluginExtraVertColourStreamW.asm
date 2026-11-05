.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern _ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE:byte
public _ZN25CCustomBuildingDNPipeline34pluginExtraVertColourStreamWriteCBEP8RwStreamiPKvii
public loc_5d6db6
.text segment byte public use32 'CODE'
_ZN25CCustomBuildingDNPipeline34pluginExtraVertColourStreamWriteCBEP8RwStreamiPKvii:
mov eax, dword ptr ds:[_ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE]
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [eax + ebx*1]
push edi
mov edi, dword ptr [esp + 010h]
push 4
push esi
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
mov esi, dword ptr [esi]
add esp, 0Ch
test esi, esi
je short loc_5d6db6
mov ecx, dword ptr [ebx + 014h]
shl ecx, 2
push ecx
push esi
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
loc_5d6db6:
mov eax, edi
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
