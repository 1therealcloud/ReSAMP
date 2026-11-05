.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwPluginRegistryGetSize:near
extern _sectorTKList:byte
public _PlaneSectorStreamGetSize
public loc_762082
public loc_76208a
public loc_76209e
public loc_7620b2
public loc_7620c2
public loc_7620f8
public loc_762100
public loc_762114
public loc_76212d
.text segment byte public use32 'CODE'
_PlaneSectorStreamGetSize:
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
mov ecx, dword ptr [eax + 8]
mov ebp, dword ptr [esp + 010h]
push esi
push edi
cmp dword ptr [ecx], 0
jge short loc_7620b2
mov eax, dword ptr [ebp + 8]
mov esi, 02Ch
test eax, 01000000h
jne short loc_76209e
xor eax, eax
mov ax, word ptr [ecx + 082h]
test bl, 010h
lea edx, [eax + eax*2]
lea esi, [edx*4 + 02Ch]
je short loc_762082
lea esi, [esi + eax*4]
loc_762082:
test bl, 8
je short loc_76208a
lea esi, [esi + eax*4]
loc_76208a:
mov edx, dword ptr [ebp + 020h]
imul edx, eax
xor eax, eax
mov ax, word ptr [ecx + 084h]
add edx, eax
lea esi, [esi + edx*8]
loc_76209e:
push ecx
push offset _sectorTKList
call near ptr __rwPluginRegistryGetSize
add esp, 8
lea edi, [eax + esi*1 + 048h]
jmp short loc_7620c2
loc_7620b2:
push ebx
push ebp
push ecx
call near ptr _PlaneSectorStreamGetSize
mov edi, eax
add esp, 0Ch
add edi, 030h
loc_7620c2:
mov ecx, dword ptr [esp + 014h]
mov ecx, dword ptr [ecx + 0Ch]
cmp dword ptr [ecx], 0
jge short loc_76212d
mov eax, dword ptr [ebp + 8]
mov esi, 02Ch
test eax, 01000000h
jne short loc_762114
xor eax, eax
mov ax, word ptr [ecx + 082h]
test bl, 010h
lea edx, [eax + eax*2]
lea esi, [edx*4 + 02Ch]
je short loc_7620f8
lea esi, [esi + eax*4]
loc_7620f8:
test bl, 8
je short loc_762100
lea esi, [esi + eax*4]
loc_762100:
mov edx, dword ptr [ebp + 020h]
imul edx, eax
xor eax, eax
mov ax, word ptr [ecx + 084h]
add edx, eax
lea esi, [esi + edx*8]
loc_762114:
push ecx
push offset _sectorTKList
call near ptr __rwPluginRegistryGetSize
add esp, 8
add eax, esi
lea eax, [edi + eax*1 + 024h]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_76212d:
push ebx
push ebp
push ecx
call near ptr _PlaneSectorStreamGetSize
add esp, 0Ch
lea eax, [edi + eax*1 + 0Ch]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
