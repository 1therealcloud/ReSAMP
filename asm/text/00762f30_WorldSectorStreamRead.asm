.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamReadInt16:near
extern _RwStreamReadReal:near
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _Z8_rwerroriz:near
extern __rpWorldSectorDeinstanceAll:near
extern __rpWorldSectorDestroyRecurse:near
extern __rwPluginRegistryInvokeRights:near
extern __rwPluginRegistryReadDataChunks:near
extern _sectorTKList:byte
extern unk_c94c10:byte
extern unk_c94c1c:byte
public _WorldSectorStreamRead
public loc_762fd4
public loc_7630ca
public loc_7630e5
public loc_7630ed
public loc_76310e
public loc_763120
public loc_763155
public loc_763177
public loc_7631ba
public loc_7631de
public loc_7631fe
public loc_763228
public loc_76326a
public loc_7632bb
public loc_7632c5
public loc_7632d7
public loc_7632fa
.text segment byte public use32 'CODE'
_WorldSectorStreamRead:
sub esp, 038h
db 08Dh,044h,024h,00h ; lea eax, [esp]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 048h]
push edi
xor ebx, ebx
push eax
push ebx
push 1
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_7632fa
mov eax, dword ptr [esp + 010h]
cmp eax, 034000h
jb near ptr loc_7632d7
cmp eax, 036003h
ja near ptr loc_7632d7
lea ecx, [esp + 01Ch]
push 02Ch
push ecx
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 02Ch
jne near ptr loc_7632fa
mov ebp, dword ptr [esp + 050h]
mov edx, dword ptr ds:[_sectorTKList]
mov esi, dword ptr [ebp]
cmp esi, ebx
lea eax, [esi + edx*1]
mov dword ptr [ebp], eax
jne short loc_762fd4
mov ecx, dword ptr ds:[_sectorTKList]
mov dword ptr [esp + 014h], 2
push ecx
push 080000013h
call near ptr _Z8_rwerroriz
lea edx, [esp + 01Ch]
mov dword ptr [esp + 020h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
loc_762fd4:
mov dword ptr [esi], 0FFFFFFFFh
mov ecx, dword ptr [esp + 028h]
lea eax, [esi + 06Ch]
lea edi, [esi + 010h]
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 030h]
lea edx, [esi + 060h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 034h]
mov dword ptr [edx], eax
mov ecx, dword ptr [esp + 038h]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [edx + 8], eax
mov cx, word ptr [esp + 01Ch]
mov word ptr [esi + 080h], cx
mov dx, word ptr [esp + 020h]
mov word ptr [esi + 084h], dx
mov ax, word ptr [esp + 024h]
mov word ptr [esi + 082h], ax
mov ecx, 8
xor eax, eax
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 030h], ebx
mov dword ptr [esi + 0Ch], ebx
rep stosd
mov ecx, dword ptr [esp + 054h]
lea eax, [esi + 038h]
mov dword ptr [esi + 03Ch], eax
mov dword ptr [esi + 07Ch], ebx
mov dword ptr [eax], eax
lea eax, [esi + 040h]
mov dword ptr [esi + 034h], ebx
mov dword ptr [esi + 078h], ebx
mov dword ptr [eax], eax
mov dword ptr [esi + 044h], eax
test dword ptr [ecx + 8], 01000000h
jne near ptr loc_76326a
mov eax, dword ptr [esp + 024h]
cmp eax, ebx
je near ptr loc_7631ba
mov ecx, dword ptr [ebp]
lea eax, [eax + eax*2]
shl eax, 2
cmp ecx, ebx
push eax
lea edx, [ecx + eax*1]
mov dword ptr [ebp], edx
mov dword ptr [esi + 8], ecx
je near ptr loc_7631de
push ecx
mov ecx, dword ptr [esp + 054h]
push ecx
call near ptr _RwStreamReadReal
add esp, 0Ch
test eax, eax
je short loc_7630ed
test byte ptr [esp + 058h], 010h
je short loc_763120
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [ebp]
cmp eax, ebx
lea edi, [edx*4]
push edi
lea ecx, [eax + edi*1]
mov dword ptr [ebp], ecx
mov dword ptr [esi + 0Ch], eax
jne short loc_76310e
loc_7630ca:
push 080000013h
mov dword ptr [esp + 01Ch], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 01Ch]
mov dword ptr [esp + 020h], eax
push edx
loc_7630e5:
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
loc_7630ed:
mov edx, dword ptr [esp + 054h]
push esi
test byte ptr [edx + 3], 1
je near ptr loc_7632c5
call near ptr __rpWorldSectorDeinstanceAll
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
loc_76310e:
push eax
mov eax, dword ptr [esp + 054h]
push eax
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, edi
jne short loc_7630ed
loc_763120:
test byte ptr [esp + 058h], 8
je short loc_763155
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [ebp]
shl ecx, 2
cmp eax, ebx
push ecx
lea edx, [eax + ecx*1]
mov dword ptr [ebp], edx
mov dword ptr [esi + 030h], eax
je near ptr loc_7631de
mov ecx, dword ptr [esp + 050h]
push eax
push ecx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
test eax, eax
je short loc_7630ed
loc_763155:
mov edx, dword ptr [esp + 054h]
mov eax, dword ptr [edx + 020h]
cmp eax, ebx
jle short loc_7631ba
xor edi, edi
mov dword ptr [esp + 058h], ebx
mov di, word ptr [esi + 082h]
shl edi, 3
cmp eax, ebx
jle short loc_7631ba
lea ebx, [esi + 010h]
loc_763177:
mov eax, dword ptr [ebp]
push edi
test eax, eax
lea ecx, [eax + edi*1]
mov dword ptr [ebp], ecx
mov dword ptr [ebx], eax
je near ptr loc_7630ca
mov edx, dword ptr [esp + 050h]
push eax
push edx
call near ptr _RwStreamReadReal
add esp, 0Ch
test eax, eax
je near ptr loc_7630ed
mov ecx, dword ptr [esp + 054h]
mov eax, dword ptr [esp + 058h]
inc eax
add ebx, 4
mov edx, dword ptr [ecx + 020h]
mov dword ptr [esp + 058h], eax
cmp eax, edx
jl short loc_763177
xor ebx, ebx
loc_7631ba:
mov eax, dword ptr [esp + 020h]
cmp eax, ebx
je near ptr loc_76326a
lea ecx, [eax*8]
mov eax, dword ptr [ebp]
cmp eax, ebx
push ecx
lea edx, [eax + ecx*1]
mov dword ptr [ebp], edx
mov dword ptr [esi + 4], eax
jne short loc_7631fe
loc_7631de:
push 080000013h
mov dword ptr [esp + 01Ch], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 020h], eax
lea eax, [esp + 01Ch]
push eax
jmp near ptr loc_7630e5
loc_7631fe:
mov ecx, dword ptr [esp + 050h]
push eax
push ecx
call near ptr _RwStreamReadInt16
add esp, 0Ch
test eax, eax
je near ptr loc_7630ed
cmp dword ptr [esp + 010h], 036002h
jae short loc_76326a
mov ecx, dword ptr [esp + 020h]
xor eax, eax
cmp ecx, ebx
jle short loc_76326a
loc_763228:
mov edx, dword ptr [esi + 4]
mov edi, dword ptr [edx + eax*8 + 4]
lea ecx, [edx + eax*8]
mov dword ptr [esp + 018h], edi
inc eax
mov edx, dword ptr [ecx]
mov dword ptr [esp + 014h], edx
mov bp, word ptr [esp + 016h]
mov word ptr [ecx], bp
mov ecx, dword ptr [esi + 4]
mov word ptr [ecx + eax*8 - 6], di
mov ecx, dword ptr [esi + 4]
mov di, word ptr [esp + 01Ah]
mov word ptr [ecx + eax*8 - 4], di
mov ecx, dword ptr [esi + 4]
mov word ptr [ecx + eax*8 - 2], dx
mov ecx, dword ptr [esp + 020h]
cmp eax, ecx
jl short loc_763228
loc_76326a:
push esi
push offset _sectorTKList
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
mov edx, dword ptr [esp + 054h]
push esi
push edx
push offset _sectorTKList
mov dword ptr ds:[unk_c94c1c], ebx
mov dword ptr ds:[unk_c94c10], ebx
call near ptr __rwPluginRegistryReadDataChunks
add esp, 014h
test eax, eax
je near ptr loc_7630ed
mov eax, dword ptr ds:[unk_c94c1c]
cmp eax, ebx
je short loc_7632bb
mov ecx, dword ptr ds:[unk_c94c10]
push ecx
push esi
push eax
push offset _sectorTKList
call near ptr __rwPluginRegistryInvokeRights
add esp, 010h
loc_7632bb:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
loc_7632c5:
call near ptr __rpWorldSectorDestroyRecurse
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 038h
ret
loc_7632d7:
push 080000004h
mov dword ptr [esp + 018h], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 01Ch], eax
lea eax, [esp + 018h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7632fa:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 038h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
