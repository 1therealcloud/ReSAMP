.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN12CPostEffects18pRasterFrontBufferE:byte
extern unk_8d5174:byte
extern unk_c400d8:byte
extern unk_c400e8:byte
extern unk_c40104:byte
extern unk_c40120:byte
extern unk_c4013c:byte
public _ZN12CPostEffects12ColourFilterE6RwRGBAS0_
.text segment byte public use32 'CODE'
_ZN12CPostEffects12ColourFilterE6RwRGBAS0_:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push 1
push 9
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 1
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [edx + 020h]
mov cx, word ptr [esp + 04Ah]
mov edx, dword ptr [esp + 048h]
movzx eax, ch
shl eax, 8
movzx esi, dl
add esp, 040h
or eax, esi
movzx edx, dh
push 6
shl eax, 8
or eax, edx
mov edx, dword ptr ds:[_RwEngineInstance]
push offset unk_8d5174
movzx ecx, cl
push 4
shl eax, 8
or eax, ecx
push offset unk_c400d8
push 3
mov dword ptr ds:[unk_c400e8], eax
mov dword ptr ds:[unk_c40104], eax
mov dword ptr ds:[unk_c40120], eax
mov dword ptr ds:[unk_c4013c], eax
call dword ptr [edx + 034h]
mov cx, word ptr [esp + 022h]
mov edx, dword ptr [esp + 020h]
movzx eax, ch
shl eax, 8
movzx esi, dl
or eax, esi
movzx edx, dh
push 6
shl eax, 8
or eax, edx
mov edx, dword ptr ds:[_RwEngineInstance]
push offset unk_8d5174
movzx ecx, cl
push 4
shl eax, 8
or eax, ecx
push offset unk_c400d8
push 3
mov dword ptr ds:[unk_c400e8], eax
mov dword ptr ds:[unk_c40104], eax
mov dword ptr ds:[unk_c40120], eax
mov dword ptr ds:[unk_c4013c], eax
call dword ptr [edx + 034h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
add esp, 040h
push 0
push 1
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
add esp, 010h
pop esi
mov dword ptr [esp + 8], 6
mov dword ptr [esp + 4], 0Bh
mov edx, dword ptr ds:[_RwEngineInstance]
jmp dword ptr [edx + 020h]
db 090h
.text ends
end
