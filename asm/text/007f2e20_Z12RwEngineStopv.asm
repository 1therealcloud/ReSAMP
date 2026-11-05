.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern _engineTKList:byte
public _Z12RwEngineStopv
public loc_7f2e6e
.text segment byte public use32 'CODE'
_Z12RwEngineStopv:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push 0
push 0
lea esi, [eax + 010h]
push 0
push 012h
push esi
call near ptr _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
mov ecx, dword ptr ds:[_RwEngineInstance]
push ecx
push offset _engineTKList
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
push 0
push 0
push 0
push 3
push esi
call near ptr _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
add esp, 030h
test eax, eax
pop esi
je short loc_7f2e6e
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + 0150h], 2
loc_7f2e6e:
ret
db 090h
.text ends
end
