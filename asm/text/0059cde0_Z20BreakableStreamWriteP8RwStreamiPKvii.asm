.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern g_BreakablePlugin:byte
public _Z20BreakableStreamWriteP8RwStreamiPKvii
public loc_59ceaf
.text segment byte public use32 'CODE'
_Z20BreakableStreamWriteP8RwStreamiPKvii:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr ds:[g_BreakablePlugin]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea esi, [ecx + eax*1]
push 4
push esi
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
mov esi, dword ptr [esi]
add esp, 0Ch
test esi, esi
je near ptr loc_59ceaf
push 034h
push esi
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
movzx eax, word ptr [esi + 4]
lea edx, [eax + eax*2]
mov eax, dword ptr [esi + 8]
shl edx, 2
push edx
push eax
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
movzx ecx, word ptr [esi + 4]
mov edx, dword ptr [esi + 0Ch]
shl ecx, 3
push ecx
push edx
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
movzx eax, word ptr [esi + 4]
mov ecx, dword ptr [esi + 010h]
shl eax, 2
push eax
push ecx
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
movzx eax, word ptr [esi + 014h]
lea edx, [eax + eax*2]
mov eax, dword ptr [esi + 018h]
shl edx, 1
push edx
push eax
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
movzx ecx, word ptr [esi + 014h]
mov edx, dword ptr [esi + 01Ch]
shl ecx, 1
push ecx
push edx
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
movzx eax, word ptr [esi + 020h]
mov ecx, dword ptr [esi + 028h]
add esp, 048h
shl eax, 5
push eax
push ecx
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
movzx edx, word ptr [esi + 020h]
mov eax, dword ptr [esi + 02Ch]
shl edx, 5
push edx
push eax
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
movzx eax, word ptr [esi + 020h]
mov edx, dword ptr [esi + 030h]
lea ecx, [eax + eax*2]
shl ecx, 2
push ecx
push edx
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 024h
loc_59ceaf:
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
