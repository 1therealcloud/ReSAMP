.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i:near
public _Z24RwEngineGetNumSubSystemsv
.text segment byte public use32 'CODE'
_Z24RwEngineGetNumSubSystemsv:
push ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
lea eax, [esp + 4]
push 0
push eax
add ecx, 010h
push 0Dh
push ecx
mov dword ptr [esp + 014h], 1
call near ptr _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
mov eax, dword ptr [esp + 014h]
add esp, 018h
ret
db 090h,090h,090h,090h,090h
.text ends
end
