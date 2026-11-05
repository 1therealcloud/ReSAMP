.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _PlaneSectorStreamGetSize:near
extern __rpMaterialListStreamGetSize:near
extern __rwPluginRegistryGetSize:near
extern _sectorTKList:byte
extern _worldTKList:byte
public _RpWorldStreamGetSize
public loc_761ef6
public loc_761efe
public loc_761f12
public loc_761f2f
public loc_761f61
public loc_761f69
public loc_761f7d
public loc_761f91
public loc_761fa1
public loc_761fd7
public loc_761fdf
public loc_761ff3
public loc_762009
public loc_76201c
public loc_762024
.text segment byte public use32 'CODE'
_RpWorldStreamGetSize:
push ecx
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov ebx, dword ptr [esi + 8]
lea eax, [esi + 010h]
push eax
mov dword ptr [esp + 01Ch], ebx
call near ptr __rpMaterialListStreamGetSize
mov ebp, dword ptr [esi + 01Ch]
add eax, 058h
mov dword ptr [esp + 014h], eax
add esp, 4
cmp dword ptr [ebp], 0
jge short loc_761f2f
mov eax, dword ptr [esi + 8]
mov edi, 02Ch
test eax, 01000000h
jne short loc_761f12
xor eax, eax
mov ax, word ptr [ebp + 082h]
test bl, 010h
lea ecx, [eax + eax*2]
lea ecx, [ecx*4 + 02Ch]
je short loc_761ef6
lea ecx, [ecx + eax*4]
loc_761ef6:
test bl, 8
je short loc_761efe
lea ecx, [ecx + eax*4]
loc_761efe:
mov edx, dword ptr [esi + 020h]
imul edx, eax
xor eax, eax
mov ax, word ptr [ebp + 084h]
add edx, eax
lea edi, [ecx + edx*8]
loc_761f12:
push ebp
push offset _sectorTKList
call near ptr __rwPluginRegistryGetSize
mov ecx, dword ptr [esp + 018h]
add esp, 8
add eax, edi
lea edi, [ecx + eax*1 + 024h]
jmp near ptr loc_762024
loc_761f2f:
mov ecx, dword ptr [ebp + 8]
cmp dword ptr [ecx], 0
jge short loc_761f91
mov eax, dword ptr [esi + 8]
mov edi, 02Ch
test eax, 01000000h
jne short loc_761f7d
xor eax, eax
mov ax, word ptr [ecx + 082h]
test bl, 010h
lea edx, [eax + eax*2]
lea edi, [edx*4 + 02Ch]
je short loc_761f61
lea edi, [edi + eax*4]
loc_761f61:
test bl, 8
je short loc_761f69
lea edi, [edi + eax*4]
loc_761f69:
mov edx, dword ptr [esi + 020h]
imul edx, eax
xor eax, eax
mov ax, word ptr [ecx + 084h]
add edx, eax
lea edi, [edi + edx*8]
loc_761f7d:
push ecx
push offset _sectorTKList
call near ptr __rwPluginRegistryGetSize
add esp, 8
lea ebx, [eax + edi*1 + 048h]
jmp short loc_761fa1
loc_761f91:
push ebx
push esi
push ecx
call near ptr _PlaneSectorStreamGetSize
mov ebx, eax
add esp, 0Ch
add ebx, 030h
loc_761fa1:
mov ecx, dword ptr [ebp + 0Ch]
cmp dword ptr [ecx], 0
jge short loc_762009
mov eax, dword ptr [esi + 8]
mov ebp, 02Ch
test eax, 01000000h
jne short loc_761ff3
xor eax, eax
mov ax, word ptr [ecx + 082h]
lea edx, [eax + eax*2]
lea edi, [edx*4 + 02Ch]
mov dl, byte ptr [esp + 018h]
test dl, 010h
je short loc_761fd7
lea edi, [edi + eax*4]
loc_761fd7:
test dl, 8
je short loc_761fdf
lea edi, [edi + eax*4]
loc_761fdf:
mov edx, dword ptr [esi + 020h]
imul edx, eax
xor eax, eax
mov ax, word ptr [ecx + 084h]
add edx, eax
lea ebp, [edi + edx*8]
loc_761ff3:
push ecx
push offset _sectorTKList
call near ptr __rwPluginRegistryGetSize
add esp, 8
add eax, ebp
lea ebx, [ebx + eax*1 + 024h]
jmp short loc_76201c
loc_762009:
mov edx, dword ptr [esp + 018h]
push edx
push esi
push ecx
call near ptr _PlaneSectorStreamGetSize
add esp, 0Ch
lea ebx, [ebx + eax*1 + 0Ch]
loc_76201c:
mov eax, dword ptr [esp + 010h]
lea edi, [eax + ebx*1 + 0Ch]
loc_762024:
push esi
push offset _worldTKList
call near ptr __rwPluginRegistryGetSize
add esp, 8
lea eax, [eax + edi*1 + 0Ch]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
