.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i:near
extern unk_c979c8:byte
extern unk_c97b00:byte
extern unk_c97b20:byte
public _Z13RwEngineClosev
public loc_7f2f62
.text segment byte public use32 'CODE'
_Z13RwEngineClosev:
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push 0
push 0
add eax, 010h
push 0
push 1
push eax
call near ptr _Z22_rwDeviceSystemRequestP8RwDeviceiPvS1_i
mov ebx, eax
add esp, 014h
test ebx, ebx
je short loc_7f2f62
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push edi
mov edi, offset unk_c979c8
mov ecx, 056h
mov esi, eax
mov dword ptr ds:[_RwEngineInstance], edi
push eax
rep movsd
call dword ptr ds:[unk_c97b00]
mov eax, dword ptr ds:[unk_c97b20]
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 4
dec eax
mov dword ptr ds:[unk_c97b20], eax
mov dword ptr [ecx + 0150h], 1
pop edi
pop esi
loc_7f2f62:
mov eax, ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
