.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _PlaneSectorStreamGetSize:near
extern _WorldSectorStreamWrite:near
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern __rwPluginRegistryGetSize:near
extern __rwStreamWriteVersionedChunkHeader:near
extern _sectorTKList:byte
public _PlaneSectorStreamWrite
public loc_762786
public loc_76278e
public loc_7627a2
public loc_7627b6
public loc_7627c6
public loc_7627fc
public loc_762804
public loc_762818
public loc_76282e
public loc_76283d
public loc_762863
public loc_762886
public loc_7628e1
public loc_762902
public loc_762916
public loc_762937
public loc_76294b
.text segment byte public use32 'CODE'
_PlaneSectorStreamWrite:
mov eax, dword ptr [esp + 4]
sub esp, 018h
mov ecx, dword ptr [eax + 8]
push ebx
mov ebx, dword ptr [esp + 02Ch]
push ebp
mov eax, dword ptr [ecx]
push esi
push edi
mov edi, dword ptr [esp + 034h]
test eax, eax
jge short loc_7627b6
mov eax, dword ptr [edi + 8]
mov esi, 02Ch
test eax, 01000000h
jne short loc_7627a2
xor eax, eax
mov ax, word ptr [ecx + 082h]
test bl, 010h
lea edx, [eax + eax*2]
lea esi, [edx*4 + 02Ch]
je short loc_762786
lea esi, [esi + eax*4]
loc_762786:
test bl, 8
je short loc_76278e
lea esi, [esi + eax*4]
loc_76278e:
mov edx, dword ptr [edi + 020h]
imul edx, eax
xor eax, eax
mov ax, word ptr [ecx + 084h]
add edx, eax
lea esi, [esi + edx*8]
loc_7627a2:
push ecx
push offset _sectorTKList
call near ptr __rwPluginRegistryGetSize
add esp, 8
lea ebp, [eax + esi*1 + 048h]
jmp short loc_7627c6
loc_7627b6:
push ebx
push edi
push ecx
call near ptr _PlaneSectorStreamGetSize
mov ebp, eax
add esp, 0Ch
add ebp, 030h
loc_7627c6:
mov ecx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [ecx + 0Ch]
cmp dword ptr [ecx], 0
jge short loc_76282e
mov eax, dword ptr [edi + 8]
mov esi, 02Ch
test eax, 01000000h
jne short loc_762818
xor eax, eax
mov ax, word ptr [ecx + 082h]
test bl, 010h
lea edx, [eax + eax*2]
lea esi, [edx*4 + 02Ch]
je short loc_7627fc
lea esi, [esi + eax*4]
loc_7627fc:
test bl, 8
je short loc_762804
lea esi, [esi + eax*4]
loc_762804:
mov edx, dword ptr [edi + 020h]
imul edx, eax
xor eax, eax
mov ax, word ptr [ecx + 084h]
add edx, eax
lea esi, [esi + edx*8]
loc_762818:
push ecx
push offset _sectorTKList
call near ptr __rwPluginRegistryGetSize
add esp, 8
add eax, esi
lea eax, [eax + ebp*1 + 024h]
jmp short loc_76283d
loc_76282e:
push ebx
push edi
push ecx
call near ptr _PlaneSectorStreamGetSize
add esp, 0Ch
lea eax, [eax + ebp*1 + 0Ch]
loc_76283d:
mov esi, dword ptr [esp + 030h]
push 0FFFFh
push 036003h
push eax
push 0Ah
push esi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_762863
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_762863:
push 0FFFFh
push 036003h
push 018h
push 1
push esi
call near ptr __rwStreamWriteVersionedChunkHeader
add esp, 014h
test eax, eax
jne short loc_762886
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_762886:
mov ebp, dword ptr [esp + 02Ch]
push 018h
mov ecx, dword ptr [ebp]
mov edx, dword ptr [ebp + 4]
mov eax, dword ptr [ebp + 8]
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
xor ecx, ecx
cmp dword ptr [eax], 0
mov edx, dword ptr [ebp + 0Ch]
setl cl
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [edx]
xor eax, eax
mov edx, dword ptr [ebp + 014h]
test ecx, ecx
mov ecx, dword ptr [ebp + 010h]
mov dword ptr [esp + 028h], edx
setl al
mov dword ptr [esp + 020h], eax
lea eax, [esp + 014h]
push eax
push esi
mov dword ptr [esp + 02Ch], ecx
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_7628e1
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_7628e1:
mov eax, dword ptr [ebp + 8]
push ebx
push edi
push esi
mov ecx, dword ptr [eax]
push eax
test ecx, ecx
jge short loc_762902
call near ptr _WorldSectorStreamWrite
add esp, 010h
test eax, eax
jne short loc_762916
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_762902:
call near ptr _PlaneSectorStreamWrite
add esp, 010h
test eax, eax
jne short loc_762916
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_762916:
mov eax, dword ptr [ebp + 0Ch]
push ebx
push edi
push esi
mov ecx, dword ptr [eax]
push eax
test ecx, ecx
jge short loc_762937
call near ptr _WorldSectorStreamWrite
add esp, 010h
test eax, eax
jne short loc_76294b
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_762937:
call near ptr _PlaneSectorStreamWrite
add esp, 010h
test eax, eax
jne short loc_76294b
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_76294b:
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
