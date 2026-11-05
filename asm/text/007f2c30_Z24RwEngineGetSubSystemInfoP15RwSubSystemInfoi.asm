.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i:near
public _Z24RwEngineGetSubSystemInfoP15RwSubSystemInfoi
public loc_7f2c57
.text segment byte public use32 'CODE'
_Z24RwEngineGetSubSystemInfoP15RwSubSystemInfoi:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 8]
push eax
push 0
push esi
add ecx, 010h
push 0Eh
push ecx
call near ptr _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
add esp, 014h
test eax, eax
jne short loc_7f2c57
pop esi
ret
loc_7f2c57:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
