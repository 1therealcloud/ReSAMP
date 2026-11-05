.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ClumpCallBack:near
extern _RwEngineInstance:byte
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _clumpTKList:byte
extern unk_c924ac:byte
public _Z13RpClumpCreatev
public loc_74a2bb
.text segment byte public use32 'CODE'
_Z13RpClumpCreatev:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c924ac]
push esi
push 030010h
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0144h]
mov esi, eax
xor ecx, ecx
add esp, 8
cmp esi, ecx
jne short loc_74a2bb
xor eax, eax
pop esi
ret
loc_74a2bb:
lea eax, [esi + 8]
push esi
mov dword ptr [esi + 0Ch], eax
push offset _clumpTKList
mov dword ptr [eax], eax
lea eax, [esi + 010h]
mov dword ptr [esi + 014h], eax
mov byte ptr [esi], 2
mov dword ptr [eax], eax
lea eax, [esi + 018h]
mov byte ptr [esi + 1], cl
mov byte ptr [esi + 2], cl
mov byte ptr [esi + 3], cl
mov dword ptr [esi + 4], ecx
mov dword ptr [eax], eax
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 024h], ecx
mov dword ptr [esi + 020h], ecx
mov dword ptr [esi + 028h], offset _ClumpCallBack
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
