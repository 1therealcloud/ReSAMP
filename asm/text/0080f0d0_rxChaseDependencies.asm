.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _PipelineCalcNumUniqueClusters:near
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern __ForAllNodesWriteClusterAllocations:near
extern __PropDownElimPath:near
extern __ReqAddEntry:near
extern __TraceClusterScopes:near
extern __TraceClusterScopes_1:near
extern sub_80f460:near
extern sub_80f540:near
extern sub_80fba0:near
public __rxChaseDependencies
public loc_80f0ff
public loc_80f117
public loc_80f131
public loc_80f149
public loc_80f156
public loc_80f191
public loc_80f1d2
public loc_80f1dd
public loc_80f1df
public loc_80f1f9
public loc_80f1ff
public loc_80f22b
public loc_80f258
public loc_80f2af
public loc_80f2c5
public loc_80f2e5
public loc_80f2ed
public loc_80f308
public loc_80f315
public loc_80f34a
public loc_80f356
public loc_80f3b6
public loc_80f3be
public loc_80f3eb
public loc_80f420
.text segment byte public use32 'CODE'
__rxChaseDependencies:
sub esp, 024h
mov ecx, dword ptr [esp + 028h]
push ebx
push ebp
push esi
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 028h], eax
push edi
lea eax, [eax + eax*4]
mov dword ptr [esp + 028h], 0
lea ebx, [ecx + eax*8 - 028h]
mov dword ptr [esp + 018h], ebx
lea ebp, [ebx + 01Ch]
mov dword ptr [esp + 014h], ebp
loc_80f0ff:
mov edx, dword ptr [ebx]
xor eax, eax
lea ecx, [edx + 020h]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [ecx]
test ecx, ecx
jbe short loc_80f156
mov esi, dword ptr [edx + 024h]
mov dword ptr [esp + 024h], esi
loc_80f117:
mov edx, dword ptr [esi]
test edx, edx
mov dword ptr [esp + 020h], edx
je near ptr loc_80f420
lea edi, [eax + 1]
mov eax, edi
cmp eax, ecx
jae short loc_80f149
lea edx, [esi + 0Ch]
loc_80f131:
mov esi, dword ptr [edx]
cmp dword ptr [esp + 020h], esi
je near ptr loc_80f3eb
inc eax
add edx, 0Ch
cmp eax, ecx
jb short loc_80f131
mov esi, dword ptr [esp + 024h]
loc_80f149:
mov eax, edi
add esi, 0Ch
cmp eax, ecx
mov dword ptr [esp + 024h], esi
jb short loc_80f117
loc_80f156:
mov edx, dword ptr [esp + 038h]
push edx
call near ptr _PipelineCalcNumUniqueClusters
push eax
push ebx
call near ptr sub_80f460
mov ecx, dword ptr [ebp]
xor edx, edx
add esp, 0Ch
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [ebp]
cmp dword ptr [eax + 8], edx
je near ptr loc_80f3be
mov eax, dword ptr [ebp - 018h]
mov dword ptr [esp + 024h], edx
cmp eax, edx
jbe near ptr loc_80f308
mov dword ptr [esp + 020h], edx
loc_80f191:
mov ecx, dword ptr [ebp - 014h]
mov eax, dword ptr [ecx + edx*4]
cmp eax, -1
je near ptr loc_80f2ed
mov ecx, dword ptr [esp + 038h]
lea eax, [eax + eax*4]
mov ebp, dword ptr [esp + 020h]
mov ecx, dword ptr [ecx + 8]
lea edi, [ecx + eax*8]
mov eax, dword ptr [ebx]
mov ecx, dword ptr [edi + 01Ch]
mov ebx, dword ptr [eax + 030h]
add ebx, ebp
xor ebp, ebp
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [eax]
test ecx, ecx
jbe near ptr loc_80f2e5
cmp ebp, ecx
mov dword ptr [esp + 01Ch], ebp
jae short loc_80f1dd
loc_80f1d2:
mov esi, dword ptr [eax + 0Ch]
mov eax, dword ptr [esp + 01Ch]
add esi, eax
jmp short loc_80f1df
loc_80f1dd:
xor esi, esi
loc_80f1df:
mov edx, dword ptr [esi]
mov eax, dword ptr [esp + 010h]
push edx
push eax
call near ptr sub_80f540
add esp, 8
cmp eax, -1
jne short loc_80f1f9
mov eax, dword ptr [ebx + 8]
jmp short loc_80f1ff
loc_80f1f9:
mov ecx, dword ptr [ebx + 4]
mov eax, dword ptr [ecx + eax*4]
loc_80f1ff:
test eax, eax
jne short loc_80f258
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 020h]
push ecx
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [edx]
mov edx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
push edx
mov edx, dword ptr [esi]
push ecx
push edx
push eax
call near ptr __ReqAddEntry
add esp, 014h
test eax, eax
jne near ptr loc_80f2c5
loc_80f22b:
push 020h
mov dword ptr [esp + 030h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 030h]
mov dword ptr [esp + 034h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
mov eax, 020h
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_80f258:
mov edx, dword ptr [esi + 4]
mov ecx, 1
cmp edx, ecx
jne short loc_80f2af
cmp eax, ecx
je short loc_80f2c5
mov edx, dword ptr [ebx]
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 02Ch], ecx
mov ecx, dword ptr [esp + 018h]
push edx
push eax
mov edx, dword ptr [ecx]
mov ecx, dword ptr [esi + 020h]
mov eax, dword ptr [edx]
mov edx, dword ptr [ecx]
mov ecx, dword ptr [esi]
push eax
mov eax, dword ptr [edx]
mov edx, dword ptr [ecx]
push eax
push edx
push 01Dh
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 048h], eax
lea eax, [esp + 044h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 01Ch
mov eax, 01Dh
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_80f2af:
cmp eax, 2
jne short loc_80f2c5
mov ecx, dword ptr [esi]
mov edx, dword ptr [esp + 038h]
push ecx
push edi
push edx
call near ptr __PropDownElimPath
add esp, 0Ch
loc_80f2c5:
mov eax, dword ptr [edi + 01Ch]
mov esi, dword ptr [esp + 01Ch]
inc ebp
add esi, 024h
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], esi
mov ecx, dword ptr [eax]
cmp ebp, ecx
jb near ptr loc_80f1d2
mov edx, dword ptr [esp + 024h]
loc_80f2e5:
mov ebx, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 014h]
loc_80f2ed:
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [ebp - 018h]
inc edx
add ecx, 0Ch
cmp edx, eax
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 020h], ecx
jb near ptr loc_80f191
loc_80f308:
mov ecx, dword ptr [esp + 010h]
xor esi, esi
cmp dword ptr [ecx], 0
jbe short loc_80f356
xor edi, edi
loc_80f315:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [edx + 8]
mov ecx, dword ptr [eax + esi*4]
test ecx, ecx
je short loc_80f34a
mov eax, dword ptr [ebp]
push ebx
mov edx, dword ptr [eax]
push edx
push ecx
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [edx + edi*1]
mov edx, dword ptr [eax + 8]
push ecx
push edx
call near ptr __ReqAddEntry
add esp, 014h
test eax, eax
je near ptr loc_80f22b
loc_80f34a:
mov eax, dword ptr [esp + 010h]
inc esi
add edi, 0Ch
cmp esi, dword ptr [eax]
jb short loc_80f315
loc_80f356:
mov eax, dword ptr [esp + 02Ch]
sub ebx, 028h
sub ebp, 028h
dec eax
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 014h], ebp
mov dword ptr [esp + 02Ch], eax
jne near ptr loc_80f0ff
mov esi, dword ptr [esp + 038h]
push esi
call near ptr __TraceClusterScopes_1
add esp, 4
test eax, eax
jne short loc_80f3b6
lea ecx, [esp + 028h]
push ecx
push esi
call near ptr __TraceClusterScopes
add esp, 8
test eax, eax
jne short loc_80f3b6
lea edx, [esp + 028h]
push edx
push esi
call near ptr sub_80fba0
add esp, 8
test eax, eax
jne short loc_80f3b6
mov eax, dword ptr [esp + 028h]
push eax
push esi
call near ptr __ForAllNodesWriteClusterAllocations
add esp, 8
loc_80f3b6:
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_80f3be:
push 020h
mov dword ptr [esp + 030h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 030h]
mov dword ptr [esp + 034h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
mov eax, 020h
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_80f3eb:
mov ecx, dword ptr [ebx]
mov eax, dword ptr [esi]
mov dword ptr [esp + 02Ch], 1
push eax
mov edx, dword ptr [ecx]
push edx
push 01Eh
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 03Ch], eax
lea eax, [esp + 038h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 010h
mov eax, 01Eh
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_80f420:
mov ecx, dword ptr [ebx]
mov dword ptr [esp + 02Ch], 1
push eax
mov edx, dword ptr [ecx]
push edx
push 01Fh
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 03Ch], eax
lea eax, [esp + 038h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 010h
mov eax, 01Fh
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
