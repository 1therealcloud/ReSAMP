.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i:near
public _Z27RwEngineGetCurrentVideoModev
public loc_7f2d48
.text segment byte public use32 'CODE'
_Z27RwEngineGetCurrentVideoModev:
push ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
lea eax, [esp + 4]
push 0
push eax
add ecx, 010h
push 0Ah
push ecx
call near ptr _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
add esp, 014h
test eax, eax
je short loc_7f2d48
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
pop ecx
ret
loc_7f2d48:
or eax, 0FFFFFFFFh
pop ecx
ret
db 090h,090h,090h
.text ends
end
