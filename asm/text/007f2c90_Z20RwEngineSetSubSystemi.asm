.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i:near
public _Z20RwEngineSetSubSystemi
.text segment byte public use32 'CODE'
_Z20RwEngineSetSubSystemi:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 0
push 0
add ecx, 010h
push 010h
push ecx
call near ptr _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
add esp, 014h
neg eax
sbb eax, eax
neg eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
