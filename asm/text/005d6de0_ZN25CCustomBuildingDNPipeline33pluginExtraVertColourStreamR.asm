.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE:byte
public _ZN25CCustomBuildingDNPipeline33pluginExtraVertColourStreamReadCBEP8RwStreamiPvii
public loc_5d6e67
public loc_5d6e86
.text segment byte public use32 'CODE'
_ZN25CCustomBuildingDNPipeline33pluginExtraVertColourStreamReadCBEP8RwStreamiPvii:
mov eax, dword ptr ds:[_ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE]
push ebp
mov ebp, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 014h]
push edi
push 4
lea ecx, [esp + 01Ch]
push ecx
push ebp
lea edi, [eax + esi*1]
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [esp + 024h]
add esp, 0Ch
test eax, eax
je short loc_5d6e86
mov edx, dword ptr [esi + 014h]
shl edx, 2
push 0
push edx
call near ptr _ZN10CMemoryMgr6MallocEj
mov dword ptr [edi], eax
mov eax, dword ptr [esi + 014h]
shl eax, 2
push 0
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov edx, dword ptr [edi]
mov dword ptr [edi + 4], eax
mov dword ptr [edi + 8], 03F800000h
mov ecx, dword ptr [esi + 014h]
shl ecx, 2
push ecx
push edx
push ebp
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov edi, dword ptr [esi + 030h]
mov edx, dword ptr [esi + 014h]
add esp, 01Ch
test edi, edi
je short loc_5d6e86
test edx, edx
mov eax, dword ptr ds:[_ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE]
mov esi, dword ptr [eax + esi*1 + 4]
jle short loc_5d6e86
lea ecx, [edi + 3]
lea eax, [esi + 2]
sub edi, esi
mov esi, edx
loc_5d6e67:
mov dl, byte ptr [ecx - 3]
mov byte ptr [eax - 2], dl
mov dl, byte ptr [edi + eax*1]
mov byte ptr [eax], dl
mov dl, byte ptr [ecx - 2]
mov byte ptr [eax - 1], dl
mov dl, byte ptr [ecx]
mov byte ptr [eax + 1], dl
add ecx, 4
add eax, 4
dec esi
jne short loc_5d6e67
loc_5d6e86:
pop edi
pop esi
mov eax, ebp
pop ebp
ret
db 090h,090h,090h,090h
.text ends
end
