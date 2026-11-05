.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z14RxPipelineLockP10RxPipeline:near
extern _Z18RxLockedPipeUnlockP10RxPipeline:near
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz:near
extern _Z8_rwerroriz:near
extern __NodeClone:near
public _RxPipelineInsertDebugNode
public loc_8071cf
public loc_8071ef
public loc_8071f9
public loc_807222
public loc_80723b
public loc_80726a
public loc_807286
public loc_80728f
public loc_8072a1
public loc_8072f9
public loc_807308
public loc_80731a
public loc_807322
public loc_807327
public loc_80732f
public loc_807337
public loc_807348
public loc_80735e
public loc_807366
public loc_80736b
public loc_807373
public loc_80737b
public loc_8073ba
public loc_8073e5
public loc_8073f1
public loc_80740d
public loc_807412
public loc_807436
public loc_807438
public loc_807464
public loc_807476
public loc_807478
public loc_8074c3
public loc_8074e0
public loc_8074e2
public loc_80752a
public loc_80752e
public loc_807546
.text segment byte public use32 'CODE'
_RxPipelineInsertDebugNode:
sub esp, 010h
push ebx
push ebp
mov ebp, dword ptr [esp + 01Ch]
push esi
test ebp, ebp
push edi
je short loc_8071ef
mov ebx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 02Ch]
test ebx, ebx
jne short loc_8071cf
test eax, eax
je short loc_8071ef
loc_8071cf:
mov ecx, dword ptr [esp + 030h]
test ecx, ecx
je short loc_8071ef
mov ecx, dword ptr [ebp + 8]
or esi, 0FFFFFFFFh
mov edi, esi
mov dword ptr [esp + 014h], esi
test ebx, ebx
mov dword ptr [esp + 010h], edi
jne short loc_8071f9
cmp eax, ecx
je short loc_807222
loc_8071ef:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 010h
ret
loc_8071f9:
mov edx, ebx
mov eax, 066666667h
sub edx, ecx
imul edx
sar edx, 4
mov eax, edx
shr eax, 01Fh
add edx, eax
lea eax, [edx + edx*4]
lea eax, [ecx + eax*8]
cmp eax, ebx
jne short loc_8071ef
cmp edx, dword ptr [ebp + 4]
jae short loc_8071ef
cmp edx, -1
je short loc_8071ef
loc_807222:
mov eax, dword ptr [esp + 02Ch]
test eax, eax
jne short loc_80723b
mov eax, dword ptr [ebx + 4]
test eax, eax
je short loc_80726a
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 010h
ret
loc_80723b:
mov esi, dword ptr [esp + 02Ch]
mov eax, 066666667h
mov edx, esi
sub edx, ecx
imul edx
sar edx, 4
mov eax, edx
shr eax, 01Fh
add edx, eax
lea eax, [edx + edx*4]
lea ecx, [ecx + eax*8]
cmp ecx, esi
jne short loc_8071ef
cmp edx, dword ptr [ebp + 4]
jae short loc_8071ef
cmp edx, -1
mov esi, edx
je short loc_8071ef
loc_80726a:
test ebx, ebx
je short loc_8072a1
mov eax, dword ptr [esp + 02Ch]
test eax, eax
je short loc_8072a1
mov ecx, dword ptr [ebx + 4]
xor eax, eax
test ecx, ecx
jbe near ptr loc_8071ef
mov edx, dword ptr [ebx + 8]
loc_807286:
cmp dword ptr [edx + eax*4], esi
jne short loc_80728f
mov edi, eax
mov eax, ecx
loc_80728f:
inc eax
cmp eax, ecx
jb short loc_807286
cmp edi, -1
mov dword ptr [esp + 010h], edi
je near ptr loc_8071ef
loc_8072a1:
mov edx, dword ptr [ebp + 0Ch]
mov eax, dword ptr ds:[_RwEngineInstance]
shl edx, 3
push 010409h
push edx
call dword ptr [eax + 0134h]
mov edx, eax
add esp, 8
test edx, edx
mov dword ptr [esp + 018h], edx
jne short loc_8072f9
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [esp + 018h], 1
shl ecx, 3
push ecx
push 080000013h
call near ptr _Z8_rwerroriz
lea edx, [esp + 020h]
mov dword ptr [esp + 024h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_8072f9:
xor esi, esi
test ebx, ebx
je short loc_807337
mov eax, dword ptr [ebp + 0Ch]
xor edi, edi
test eax, eax
jbe short loc_807337
loc_807308:
mov eax, dword ptr [ebx + 0Ch]
mov eax, dword ptr [eax + edi*4]
test eax, eax
je short loc_80732f
mov ecx, dword ptr [eax]
xor eax, eax
test esi, esi
jbe short loc_807327
loc_80731a:
cmp dword ptr [edx + eax*4], ecx
jne short loc_807322
lea eax, [esi + 1]
loc_807322:
inc eax
cmp eax, esi
jb short loc_80731a
loc_807327:
cmp eax, esi
jne short loc_80732f
mov dword ptr [edx + eax*4], ecx
inc esi
loc_80732f:
mov eax, dword ptr [ebp + 0Ch]
inc edi
cmp edi, eax
jb short loc_807308
loc_807337:
mov eax, dword ptr [esp + 02Ch]
test eax, eax
je short loc_80737b
mov eax, dword ptr [ebp + 0Ch]
xor edi, edi
test eax, eax
jbe short loc_80737b
loc_807348:
mov ecx, dword ptr [esp + 02Ch]
mov eax, dword ptr [ecx + 0Ch]
mov eax, dword ptr [eax + edi*4]
test eax, eax
je short loc_807373
mov ecx, dword ptr [eax]
xor eax, eax
test esi, esi
jbe short loc_80736b
loc_80735e:
cmp dword ptr [edx + eax*4], ecx
jne short loc_807366
lea eax, [esi + 1]
loc_807366:
inc eax
cmp eax, esi
jb short loc_80735e
loc_80736b:
cmp eax, esi
jne short loc_807373
mov dword ptr [edx + eax*4], ecx
inc esi
loc_807373:
mov eax, dword ptr [ebp + 0Ch]
inc edi
cmp edi, eax
jb short loc_807348
loc_80737b:
push ebp
call near ptr _Z14RxPipelineLockP10RxPipeline
add esp, 4
test eax, eax
je near ptr loc_8071ef
mov ecx, dword ptr [esp + 030h]
push 0
lea edx, [esp + 018h]
push ecx
push edx
push eax
call near ptr _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz
mov ecx, eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 040h], ecx
add esp, 010h
mov ecx, dword ptr [ecx + 8]
lea eax, [eax + eax*4]
xor ebp, ebp
test esi, esi
lea ebx, [ecx + eax*8]
jbe short loc_807412
loc_8073ba:
mov eax, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 018h]
mov ecx, dword ptr [eax]
mov edi, dword ptr [edx + ebp*4]
test ecx, ecx
je short loc_80740d
test ebx, ebx
je short loc_80740d
mov ecx, dword ptr [ebx]
test ecx, ecx
je short loc_80740d
test edi, edi
je short loc_80740d
mov edx, dword ptr [ecx + 020h]
xor eax, eax
test edx, edx
jbe short loc_8073f1
mov ecx, dword ptr [ecx + 024h]
loc_8073e5:
cmp dword ptr [ecx], edi
je short loc_80740d
inc eax
add ecx, 0Ch
cmp eax, edx
jb short loc_8073e5
loc_8073f1:
push edi
push ebx
call near ptr __NodeClone
add esp, 8
test eax, eax
je short loc_80740d
mov ecx, dword ptr [eax + 020h]
mov edx, dword ptr [eax + 028h]
mov dword ptr [edx + ecx*4 - 4], 2
loc_80740d:
inc ebp
cmp ebp, esi
jb short loc_8073ba
loc_807412:
mov eax, dword ptr [esp + 028h]
test eax, eax
je near ptr loc_8074c3
mov edi, dword ptr [esp + 010h]
mov edx, eax
cmp dword ptr [edx], 0
je short loc_807436
cmp edi, dword ptr [edx + 4]
jae short loc_807436
mov eax, dword ptr [edx + 8]
lea ecx, [eax + edi*4]
jmp short loc_807438
loc_807436:
xor ecx, ecx
loc_807438:
mov ebp, dword ptr [esp + 030h]
cmp dword ptr [ebp], 0
je short loc_807464
test ecx, ecx
je short loc_807464
mov esi, dword ptr [esp + 02Ch]
test esi, esi
je short loc_807464
mov eax, dword ptr [ecx]
mov ebp, dword ptr [ebp + 8]
lea eax, [eax + eax*4]
lea eax, [ebp + eax*8]
cmp eax, esi
jne short loc_807464
mov dword ptr [ecx], 0FFFFFFFFh
loc_807464:
cmp dword ptr [edx], 0
je short loc_807476
cmp edi, dword ptr [edx + 4]
jae short loc_807476
mov ecx, dword ptr [edx + 8]
lea edi, [ecx + edi*4]
jmp short loc_807478
loc_807476:
xor edi, edi
loc_807478:
mov edx, dword ptr [esp + 030h]
cmp dword ptr [edx], 0
je short loc_8074c3
test edi, edi
je short loc_8074c3
cmp dword ptr [edi], -1
jne short loc_8074c3
test ebx, ebx
je short loc_8074c3
cmp dword ptr [ebx], 0
je short loc_8074c3
mov ebp, edx
mov ecx, ebx
mov eax, 066666667h
mov esi, dword ptr [ebp + 8]
sub ecx, esi
imul ecx
sar edx, 4
mov eax, edx
shr eax, 01Fh
add edx, eax
lea ecx, [edx + edx*4]
lea eax, [esi + ecx*8]
cmp eax, ebx
jne short loc_8074c3
cmp edx, dword ptr [ebp + 4]
jae short loc_8074c3
cmp edx, -1
je short loc_8074c3
mov dword ptr [edi], edx
loc_8074c3:
mov ebp, dword ptr [esp + 02Ch]
test ebp, ebp
je short loc_80752a
test ebx, ebx
je short loc_8074e0
cmp dword ptr [ebx], 0
je short loc_8074e0
mov eax, dword ptr [ebx + 4]
test eax, eax
jbe short loc_8074e0
mov edi, dword ptr [ebx + 8]
jmp short loc_8074e2
loc_8074e0:
xor edi, edi
loc_8074e2:
mov ebx, dword ptr [esp + 030h]
cmp dword ptr [ebx], 0
je short loc_80752e
test edi, edi
je short loc_80752e
cmp dword ptr [edi], -1
jne short loc_80752e
cmp dword ptr [ebp], 0
je short loc_80752e
mov esi, dword ptr [ebx + 8]
mov ecx, ebp
sub ecx, esi
mov eax, 066666667h
imul ecx
sar edx, 4
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
lea eax, [edx + edx*4]
lea ecx, [esi + eax*8]
cmp ecx, ebp
jne short loc_80752e
cmp edx, dword ptr [ebx + 4]
jae short loc_80752e
cmp edx, -1
je short loc_80752e
mov dword ptr [edi], edx
jmp short loc_80752e
loc_80752a:
mov ebx, dword ptr [esp + 030h]
loc_80752e:
push ebx
call near ptr _Z18RxLockedPipeUnlockP10RxPipeline
mov esi, eax
add esp, 4
test esi, esi
jne short loc_807546
push ebx
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
loc_807546:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
add esp, 4
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
