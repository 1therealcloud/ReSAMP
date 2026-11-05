.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwStreamReadInt32:near
extern __rpMaterialListGetMaterial:near
extern unk_c9b8c0:byte
public __rpMeshRead
public loc_758ee2
public loc_758eef
public loc_758f10
public loc_758f1e
public loc_758f25
public loc_758fa6
public loc_759001
public loc_75900e
public loc_759015
public loc_759028
public loc_759053
public loc_759062
public loc_75906e
public loc_759072
public loc_759081
.text segment byte public use32 'CODE'
__rpMeshRead:
mov ecx, dword ptr [esp + 4]
sub esp, 0420h
lea eax, [esp + 8]
push ebx
push ebp
push esi
push edi
push 0Ch
push eax
push ecx
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_758eef
loc_758ee2:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0420h
ret
loc_758eef:
mov edx, dword ptr [esp + 01Ch]
lea eax, [edx + 1]
mov edx, dword ptr [esp + 0438h]
shl eax, 4
mov cl, byte ptr [edx]
cmp cl, 8
jne short loc_758f10
test dword ptr [edx + 8], 01000000h
je short loc_758f1e
loc_758f10:
cmp cl, 7
jne short loc_758f25
test dword ptr [edx + 8], 01000000h
jne short loc_758f25
loc_758f1e:
mov ecx, dword ptr [esp + 020h]
lea eax, [eax + ecx*2]
loc_758f25:
mov edx, dword ptr ds:[_RwEngineInstance]
push 030502h
push eax
call dword ptr [edx + 0134h]
mov edi, eax
add esp, 8
test edi, edi
mov dword ptr [esp + 024h], edi
je near ptr loc_759081
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 018h]
lea esi, [edi + 010h]
mov dword ptr [edi], ecx
mov dx, word ptr [esp + 01Ch]
lea eax, [eax + eax*2]
mov word ptr [edi + 4], dx
mov ecx, dword ptr ds:[_RwEngineInstance]
lea ebx, [esi + eax*4]
mov eax, dword ptr ds:[unk_c9b8c0]
xor ebp, ebp
mov dword ptr [esp + 010h], esi
mov dx, word ptr [eax + ecx*1]
mov word ptr [edi + 6], dx
mov eax, dword ptr [esp + 020h]
mov dword ptr [edi + 8], eax
mov dword ptr [edi + 0Ch], 0
mov eax, dword ptr ds:[unk_c9b8c0]
mov ecx, dword ptr ds:[_RwEngineInstance]
inc word ptr [eax + ecx*1]
mov bp, word ptr [edi + 4]
test ebp, ebp
jbe near ptr loc_759081
loc_758fa6:
mov edx, dword ptr [esp + 0434h]
lea ecx, [esp + 028h]
push 8
dec ebp
push ecx
push edx
mov dword ptr [esp + 020h], ebp
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je near ptr loc_758ee2
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 043Ch]
mov eax, dword ptr [esp + 028h]
push ecx
push edx
mov dword ptr [esi + 4], eax
call near ptr __rpMaterialListGetMaterial
mov ecx, dword ptr [esp + 0440h]
mov dword ptr [esi + 8], eax
mov dword ptr [esi], ebx
add esp, 8
mov al, byte ptr [ecx]
cmp al, 8
jne short loc_759001
test dword ptr [ecx + 8], 01000000h
je short loc_75900e
loc_759001:
cmp al, 7
jne short loc_759072
test dword ptr [ecx + 8], 01000000h
jne short loc_759072
loc_75900e:
mov ebp, dword ptr [esi + 4]
test ebp, ebp
jbe short loc_75906e
loc_759015:
cmp ebp, 0100h
lea esi, [esp + 030h]
mov edi, ebp
jb short loc_759028
mov edi, 0100h
loc_759028:
mov edx, dword ptr [esp + 0434h]
lea eax, [edi*4]
lea ecx, [esp + 030h]
push eax
push ecx
push edx
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je near ptr loc_758ee2
sub ebp, edi
test edi, edi
jbe short loc_759062
loc_759053:
mov ax, word ptr [esi]
add esi, 4
mov word ptr [ebx], ax
add ebx, 2
dec edi
jne short loc_759053
loc_759062:
test ebp, ebp
ja short loc_759015
mov esi, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 024h]
loc_75906e:
mov ebp, dword ptr [esp + 014h]
loc_759072:
add esi, 0Ch
test ebp, ebp
mov dword ptr [esp + 010h], esi
ja near ptr loc_758fa6
loc_759081:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 0420h
ret
db 090h,090h
.text ends
end
