.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _RwRasterSubRaster
public loc_7fb224
.text segment byte public use32 'CODE'
_RwRasterSubRaster:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov al, byte ptr [esi + 021h]
test al, al
jns short loc_7fb224
mov eax, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 010h]
push 0
push edi
mov ecx, dword ptr [eax + 8]
push esi
mov dword ptr [esi + 0Ch], ecx
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [esi + 010h], edx
mov cx, word ptr [edi + 01Ch]
add cx, word ptr [eax]
mov word ptr [esi + 01Ch], cx
mov dx, word ptr [edi + 01Eh]
add dx, word ptr [eax + 4]
mov word ptr [esi + 01Eh], dx
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 078h]
add esp, 0Ch
test eax, eax
je short loc_7fb224
mov ecx, dword ptr [edi]
mov eax, esi
mov dword ptr [esi], ecx
pop edi
pop esi
ret
loc_7fb224:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
