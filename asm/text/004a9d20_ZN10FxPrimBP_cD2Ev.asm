.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN15FxInfoManager_cD2Ev:near
extern _ZN6List_cD2Ev:near
extern _ZTV10FxPrimBP_c:byte
extern _eh_handler_4a9d20:near
public _ZN10FxPrimBP_cD2Ev
public loc_4a9d5d
public loc_4a9d70
public loc_4a9d83
public loc_4a9d96
.text segment byte public use32 'CODE'
_ZN10FxPrimBP_cD2Ev:
push -1
push offset _eh_handler_4a9d20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset _ZTV10FxPrimBP_c
mov eax, dword ptr [esi + 0Ch]
xor edi, edi
cmp eax, edi
mov dword ptr [esp + 014h], edi
je short loc_4a9d5d
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + 0Ch], edi
loc_4a9d5d:
mov eax, dword ptr [esi + 010h]
cmp eax, edi
je short loc_4a9d70
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + 010h], edi
loc_4a9d70:
mov eax, dword ptr [esi + 014h]
cmp eax, edi
je short loc_4a9d83
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + 014h], edi
loc_4a9d83:
mov eax, dword ptr [esi + 014h]
cmp eax, edi
je short loc_4a9d96
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + 014h], edi
loc_4a9d96:
lea ecx, [esi + 02Ch]
call near ptr _ZN15FxInfoManager_cD2Ev
lea ecx, [esi + 020h]
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN6List_cD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
