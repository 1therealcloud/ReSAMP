.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _LockPipelineExpandData:near
extern _PipelineTopSort:near
extern _ReallocAndFixupSuperBlock:near
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern __rxChaseDependencies:near
extern unk_c9a6b4:byte
extern unk_c9a6b8:byte
extern unk_c9bc60:byte
public _Z18RxLockedPipeUnlockP10RxPipeline
public loc_805f8a
public loc_805f9c
public loc_805fa9
public loc_805fb7
public loc_805fbd
public loc_805fd6
public loc_80600b
public loc_80603d
public loc_806048
public loc_80605c
public loc_806080
public loc_806097
public loc_8060be
public loc_8060cd
public loc_8060d8
public loc_8060e4
public loc_8060f4
public loc_806107
public loc_80610f
public loc_80611a
public loc_80612f
public loc_80613b
public loc_806146
public loc_80614e
public loc_80616b
public loc_80617e
public loc_8061a8
public loc_8061aa
public loc_8061d2
public loc_806221
public loc_806254
public loc_80626e
public loc_80627c
public loc_80628f
public loc_8062c5
public loc_806316
public loc_806328
public loc_80633a
public loc_806361
public loc_806372
public loc_806382
public loc_80638f
public loc_8063aa
public loc_8063b2
public loc_8063c2
public loc_8063d8
public loc_8063e6
public loc_8063eb
public loc_8063fa
public loc_80640e
public loc_806424
public loc_80642f
public loc_806443
public loc_80646d
public loc_80649a
public loc_8064ba
.text segment byte public use32 'CODE'
_Z18RxLockedPipeUnlockP10RxPipeline:
sub esp, 014h
push ebx
mov ebx, dword ptr [esp + 01Ch]
push ebp
push esi
push edi
xor edi, edi
cmp ebx, edi
je near ptr loc_80646d
cmp dword ptr [ebx], edi
je near ptr loc_80649a
mov esi, dword ptr [ebx + 4]
cmp esi, edi
je near ptr loc_8063b2
mov eax, dword ptr [ebx + 028h]
mov dword ptr [esp + 018h], edi
cmp eax, esi
jae near ptr loc_806443
mov ecx, dword ptr [ebx + 8]
lea eax, [eax + eax*4]
cmp dword ptr [ecx + eax*8], edi
je near ptr loc_806443
mov dword ptr [esp + 028h], edi
loc_805f8a:
mov dword ptr [esp + 01Ch], edi
or edi, 0FFFFFFFFh
test esi, esi
jbe short loc_805fd6
mov ebp, dword ptr [ebx + 8]
mov dword ptr [esp + 010h], esi
loc_805f9c:
mov eax, dword ptr [ebp]
mov edx, dword ptr [eax + 020h]
test edx, edx
jbe short loc_805fbd
mov ecx, dword ptr [eax + 024h]
loc_805fa9:
mov eax, dword ptr [ecx]
cmp eax, dword ptr [esp + 01Ch]
jbe short loc_805fb7
cmp eax, edi
jae short loc_805fb7
mov edi, eax
loc_805fb7:
add ecx, 0Ch
dec edx
jne short loc_805fa9
loc_805fbd:
mov eax, dword ptr [esp + 010h]
add ebp, 028h
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_805f9c
cmp edi, -1
je short loc_805fd6
inc dword ptr [esp + 028h]
jmp short loc_805f8a
loc_805fd6:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9bc60]
mov eax, dword ptr [edx + ecx*1 + 038h]
lea ecx, [eax + eax*4]
lea ebp, [eax + eax*2]
lea eax, [esi + esi*4]
lea edi, [ecx + ecx*8]
shl edi, 2
shl ebp, 2
shl eax, 3
test esi, esi
jbe short loc_80600b
mov ecx, dword ptr [ebx + 8]
mov ecx, dword ptr [ecx + 4]
imul ecx, esi
lea eax, [eax + ecx*4]
loc_80600b:
mov ecx, dword ptr [esp + 028h]
lea edx, [ecx + ecx*2]
lea edx, [ecx + edx*4]
lea edx, [edx*4 + 014h]
imul edx, esi
add edx, eax
lea eax, [esi + 5]
add ebp, edx
imul eax, ecx
inc ecx
imul ecx, esi
add eax, ecx
shl eax, 2
test esi, esi
jbe short loc_80605c
mov edx, dword ptr [ebx + 8]
mov dword ptr [esp + 010h], esi
loc_80603d:
mov ecx, dword ptr [edx]
mov esi, dword ptr [ecx + 034h]
test esi, esi
je short loc_806048
add eax, esi
loc_806048:
mov ecx, dword ptr [ecx + 020h]
add edx, 028h
lea eax, [eax + ecx*4]
mov ecx, dword ptr [esp + 010h]
dec ecx
mov dword ptr [esp + 010h], ecx
jne short loc_80603d
loc_80605c:
mov ecx, dword ptr [esp + 028h]
mov esi, edi
mov dword ptr [esp + 028h], esi
lea edx, [ecx*8]
sub edx, ecx
lea eax, [eax + edx*4]
lea ebp, [eax + ebp*1 + 014h]
cmp ebp, edi
jbe short loc_806080
mov dword ptr [esp + 028h], ebp
mov esi, ebp
loc_806080:
cmp esi, dword ptr [ebx + 024h]
jbe short loc_806097
push esi
push ebx
call near ptr _ReallocAndFixupSuperBlock
add esp, 8
test eax, eax
je near ptr loc_8064ba
loc_806097:
mov ecx, dword ptr [ebx + 020h]
xor edi, edi
add ecx, esi
mov dword ptr ds:[unk_c9a6b8], edi
mov dword ptr ds:[unk_c9a6b4], ecx
mov edx, dword ptr [ebx + 4]
mov eax, dword ptr [ebx + 8]
xor ecx, ecx
cmp edx, edi
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], edi
jbe short loc_8060d8
loc_8060be:
cmp dword ptr [eax], edi
je short loc_8060cd
mov edx, dword ptr [eax + 01Ch]
mov dword ptr [edx + 4], edi
mov edx, dword ptr [eax + 01Ch]
mov dword ptr [edx], edi
loc_8060cd:
mov edx, dword ptr [ebx + 4]
add eax, 028h
inc ecx
cmp ecx, edx
jb short loc_8060be
loc_8060d8:
mov eax, dword ptr [ebx + 4]
mov edx, dword ptr [ebx + 8]
xor ebp, ebp
cmp eax, edi
jbe short loc_80611a
loc_8060e4:
cmp dword ptr [edx], edi
je short loc_80610f
mov eax, dword ptr [edx + 4]
cmp eax, edi
je short loc_80610f
mov ecx, dword ptr [edx + 8]
mov esi, eax
loc_8060f4:
mov eax, dword ptr [ecx]
cmp eax, -1
je short loc_806107
mov edi, dword ptr [ebx + 8]
lea eax, [eax + eax*4]
mov eax, dword ptr [edi + eax*8 + 01Ch]
inc dword ptr [eax]
loc_806107:
add ecx, 4
dec esi
jne short loc_8060f4
xor edi, edi
loc_80610f:
mov eax, dword ptr [ebx + 4]
add edx, 028h
inc ebp
cmp ebp, eax
jb short loc_8060e4
loc_80611a:
mov edx, dword ptr [ebx + 028h]
mov ecx, dword ptr [ebx + 8]
lea eax, [edx + edx*4]
mov eax, dword ptr [ecx + eax*8 + 01Ch]
cmp dword ptr [eax], edi
je short loc_80612f
push 024h
jmp short loc_8061aa
loc_80612f:
mov esi, dword ptr [ebx + 4]
xor eax, eax
cmp esi, edi
jbe short loc_80614e
add ecx, 01Ch
loc_80613b:
cmp eax, edx
je short loc_806146
mov ebp, dword ptr [ecx]
cmp dword ptr [ebp], edi
je short loc_80617e
loc_806146:
inc eax
add ecx, 028h
cmp eax, esi
jb short loc_80613b
loc_80614e:
lea eax, [esp + 010h]
push edx
push eax
call near ptr _PipelineTopSort
mov edx, dword ptr [ebx + 4]
add esp, 8
xor ecx, ecx
cmp edx, edi
jbe short loc_8061d2
mov eax, dword ptr [ebx + 8]
add eax, 01Ch
loc_80616b:
mov esi, dword ptr [eax]
mov ebp, dword ptr [esi]
cmp ebp, dword ptr [esi + 4]
jne short loc_8061a8
inc ecx
add eax, 028h
cmp ecx, edx
jb short loc_80616b
jmp short loc_8061d2
loc_80617e:
push 022h
mov dword ptr [esp + 020h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 020h]
mov dword ptr [esp + 024h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_8061a8:
push 01Ch
loc_8061aa:
mov dword ptr [esp + 020h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 020h]
mov dword ptr [esp + 024h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_8061d2:
mov dword ptr [ebx + 028h], edi
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9bc60]
mov eax, dword ptr [eax + edx*1 + 038h]
mov edx, dword ptr [ebx + 8]
lea ecx, [eax + eax*4]
shl eax, 7
lea edx, [edx + ecx*8]
mov ecx, dword ptr [ebx + 4]
mov dword ptr [esp + 010h], edx
add edx, eax
mov eax, dword ptr [ebx + 020h]
lea esi, [ecx + ecx*2]
lea esi, [edx + esi*4 - 0Ch]
mov edx, dword ptr [esp + 028h]
mov dword ptr [esp + 01Ch], esi
lea eax, [eax + edx*1 - 0Ch]
lea edx, [ecx - 1]
test edx, edx
jl short loc_806254
lea ecx, [edx + edx*4]
shl ecx, 3
inc edx
mov dword ptr [esp + 028h], edx
loc_806221:
mov edx, esi
mov edi, eax
sub esi, 0Ch
sub ecx, 028h
mov ebp, dword ptr [edx]
mov dword ptr [edi], ebp
mov ebp, dword ptr [edx + 4]
mov dword ptr [edi + 4], ebp
mov edx, dword ptr [edx + 8]
mov dword ptr [edi + 8], edx
mov edx, dword ptr [ebx + 8]
mov dword ptr [ecx + edx*1 + 044h], eax
mov edx, dword ptr [esp + 028h]
sub eax, 0Ch
dec edx
mov dword ptr [esp + 028h], edx
jne short loc_806221
mov dword ptr [esp + 01Ch], esi
loc_806254:
mov eax, dword ptr [ebx + 4]
mov edx, dword ptr [ebx + 8]
test eax, eax
lea ecx, [eax + eax*4]
mov dword ptr [esp + 028h], 0
lea ebp, [edx + ecx*8]
jbe short loc_8062c5
xor eax, eax
loc_80626e:
mov ecx, dword ptr [edx + eax*1 + 4]
test ecx, ecx
jne short loc_80627c
mov dword ptr [edx + eax*1 + 8], ecx
jmp short loc_80628f
loc_80627c:
mov esi, dword ptr [esp + 010h]
mov edi, ebp
rep movsd
mov edx, dword ptr [ebx + 8]
mov esi, dword ptr [esp + 01Ch]
mov dword ptr [eax + edx*1 + 8], ebp
loc_80628f:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [ebx + 8]
mov edi, dword ptr [esp + 018h]
add ecx, 080h
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [edx + eax*1 + 4]
add edi, ecx
add eax, 028h
lea ebp, [ebp + ecx*4]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 018h], edi
mov edi, dword ptr [ebx + 4]
inc ecx
cmp ecx, edi
mov dword ptr [esp + 028h], ecx
jb short loc_80626e
loc_8062c5:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 010h]
push ebx
mov dword ptr ds:[unk_c9a6b4], esi
lea edx, [ecx + eax*4]
mov dword ptr ds:[unk_c9a6b8], edx
call near ptr __rxChaseDependencies
add esp, 4
test eax, eax
jne near ptr loc_8064ba
mov eax, dword ptr ds:[unk_c9a6b8]
mov ebp, dword ptr [ebx + 020h]
sub eax, ebp
push eax
push ebx
call near ptr _ReallocAndFixupSuperBlock
add esp, 8
test eax, eax
je near ptr loc_80642f
mov ecx, dword ptr [ebx + 4]
xor edx, edx
xor eax, eax
cmp ecx, edx
jbe short loc_806328
xor ecx, ecx
loc_806316:
mov esi, dword ptr [ebx + 8]
inc eax
mov dword ptr [ecx + esi*1 + 01Ch], edx
mov esi, dword ptr [ebx + 4]
add ecx, 028h
cmp eax, esi
jb short loc_806316
loc_806328:
mov eax, dword ptr [ebx + 4]
dec eax
mov dword ptr [esp + 028h], eax
js short loc_806382
mov edi, eax
lea edi, [edi + edi*4]
shl edi, 3
loc_80633a:
mov eax, dword ptr [ebx + 8]
mov esi, dword ptr [edi + eax*1]
lea ebp, [edi + eax*1]
mov eax, dword ptr [esi + 03Ch]
test eax, eax
lea ecx, [eax + 1]
mov dword ptr [esi + 03Ch], ecx
jne short loc_806361
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_806361
push esi
call eax
add esp, 4
test eax, eax
je short loc_8063d8
loc_806361:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_806372
push ebp
call eax
add esp, 4
test eax, eax
je short loc_8063c2
loc_806372:
mov eax, dword ptr [esp + 028h]
sub edi, 028h
dec eax
test eax, eax
mov dword ptr [esp + 028h], eax
jge short loc_80633a
loc_806382:
mov ebp, dword ptr [ebx + 4]
dec ebp
js short loc_8063b2
lea esi, [ebp + ebp*4]
shl esi, 3
loc_80638f:
mov edx, dword ptr [ebx + 8]
mov ecx, dword ptr [esi + edx*1]
lea eax, [esi + edx*1]
mov ecx, dword ptr [ecx + 018h]
test ecx, ecx
je short loc_8063aa
push ebx
push eax
call ecx
add esp, 8
test eax, eax
je short loc_8063e6
loc_8063aa:
dec ebp
sub esi, 028h
test ebp, ebp
jge short loc_80638f
loc_8063b2:
pop edi
pop esi
mov dword ptr [ebx], 0
mov eax, ebx
pop ebp
pop ebx
add esp, 014h
ret
loc_8063c2:
mov eax, dword ptr [esi + 03Ch]
dec eax
mov dword ptr [esi + 03Ch], eax
jne short loc_8063d8
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_8063d8
push esi
call eax
add esp, 4
loc_8063d8:
mov ecx, dword ptr [ebx + 4]
mov esi, dword ptr [esp + 028h]
mov eax, ecx
sub eax, esi
dec eax
jmp short loc_8063eb
loc_8063e6:
mov ecx, dword ptr [ebx + 4]
mov eax, ecx
loc_8063eb:
mov ebp, ecx
sub ebp, eax
cmp ebp, ecx
jae short loc_80642f
lea edi, [ebp + ebp*4]
shl edi, 3
loc_8063fa:
mov eax, dword ptr [ebx + 8]
add eax, edi
mov esi, dword ptr [eax]
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_80640e
push eax
call ecx
add esp, 4
loc_80640e:
mov eax, dword ptr [esi + 03Ch]
dec eax
mov dword ptr [esi + 03Ch], eax
jne short loc_806424
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_806424
push esi
call eax
add esp, 4
loc_806424:
mov eax, dword ptr [ebx + 4]
inc ebp
add edi, 028h
cmp ebp, eax
jb short loc_8063fa
loc_80642f:
push ebx
push ebx
call near ptr _LockPipelineExpandData
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_806443:
push 024h
mov dword ptr [esp + 020h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 020h]
mov dword ptr [esp + 024h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_80646d:
push 080000016h
mov dword ptr [esp + 020h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 020h]
mov dword ptr [esp + 024h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_80649a:
push 034h
mov dword ptr [esp + 020h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 024h], eax
lea eax, [esp + 020h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_8064ba:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
