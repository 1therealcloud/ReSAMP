.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _HeapAllocFrom:near
extern _HeapSuperBlockReset:near
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern aHeapResizedFrom:byte
public _RxHeapAlloc
public loc_809ac8
public loc_809ae1
public loc_809b3a
public loc_809b69
public loc_809b86
public loc_809b96
public loc_809bc7
.text segment byte public use32 'CODE'
_RxHeapAlloc:
sub esp, 0108h
mov eax, dword ptr [esp + 0110h]
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 011Ch]
lea ebp, [eax + 01Fh]
and ebp, 0FFFFFFE0h
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [edi + 0Ch]
lea eax, [edx + ecx*8 - 8]
loc_809ac8:
cmp dword ptr [eax], ebp
jae near ptr loc_809b69
sub eax, 8
dec ecx
jne short loc_809ac8
mov eax, dword ptr [edi]
lea ebx, [ebp + 060h]
cmp ebx, eax
jae short loc_809ae1
mov ebx, eax
loc_809ae1:
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [ebx + 08Bh]
push 01040409h
push eax
call dword ptr [ecx + 0134h]
mov esi, eax
add esp, 8
test esi, esi
je near ptr loc_809b96
lea edx, [esi + 08Bh]
mov dword ptr [esi + 4], ebx
and edx, 0FFFFFF80h
mov dword ptr [esi + 8], 0
mov dword ptr [esi], edx
mov eax, dword ptr [edi + 4]
push edi
push eax
push esi
call near ptr _HeapSuperBlockReset
add esp, 0Ch
test eax, eax
je short loc_809b86
mov ecx, dword ptr [edi + 4]
xor eax, eax
mov dword ptr [esi + 8], ecx
mov dword ptr [edi + 4], esi
mov ecx, esi
loc_809b3a:
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
add eax, edx
test ecx, ecx
jne short loc_809b3a
push eax
sub eax, ebx
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esp + 020h]
push offset aHeapResizedFrom
push edx
call dword ptr [eax + 0F0h]
mov esi, dword ptr [esi]
add esp, 010h
add esi, 020h
jmp short loc_809bc7
loc_809b69:
push ebp
push eax
push edi
mov dword ptr [edi + 018h], 1
call near ptr _HeapAllocFrom
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 0108h
ret
loc_809b86:
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [ecx + 0138h]
add esp, 4
loc_809b96:
push ebp
push 080000013h
mov dword ptr [esp + 018h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 01Ch], eax
lea eax, [esp + 018h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 0108h
ret
loc_809bc7:
test esi, esi
je short loc_809b96
mov dword ptr [edi + 018h], 1
mov edx, dword ptr [esi + 0Ch]
push ebp
push edx
push edi
call near ptr _HeapAllocFrom
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 0108h
ret
db 090h,090h,090h,090h,090h
.text ends
end
