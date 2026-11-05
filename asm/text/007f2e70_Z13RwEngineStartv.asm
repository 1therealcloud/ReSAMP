.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwImageSetGamma:near
extern _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i:near
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _engineTKList:byte
public _Z13RwEngineStartv
public loc_7f2edd
public loc_7f2eee
.text segment byte public use32 'CODE'
_Z13RwEngineStartv:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push 0
push 0
lea esi, [eax + 010h]
push 0
push 2
push esi
call near ptr _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
add esp, 014h
test eax, eax
je short loc_7f2eee
mov ecx, dword ptr ds:[_RwEngineInstance]
push ecx
push offset _engineTKList
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
add esp, 8
test eax, eax
je short loc_7f2edd
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [edx + 010h]
push eax
call near ptr _RwImageSetGamma
push 0
push 0
push 0
push 011h
push esi
call near ptr _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 018h
mov eax, 1
mov dword ptr [ecx + 0150h], 3
pop esi
ret
loc_7f2edd:
push 0
push 0
push 0
push 3
push esi
call near ptr _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
add esp, 014h
loc_7f2eee:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
