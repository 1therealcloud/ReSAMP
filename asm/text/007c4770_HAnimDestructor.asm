.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtAnimInterpolatorDestroy:near
extern _RwEngineInstance:byte
extern unk_c9b8c8:byte
extern unk_c9b8cc:byte
public _HAnimDestructor
public loc_7c4798
public loc_7c47aa
public loc_7c47ce
public loc_7c47e1
public loc_7c4817
public loc_7c481b
public loc_7c481f
.text segment byte public use32 'CODE'
_HAnimDestructor:
mov eax, dword ptr ds:[unk_c9b8c8]
mov edx, dword ptr [esp + 4]
push ebx
push ebp
lea ebp, [eax + edx*1]
push esi
xor ebx, ebx
mov esi, dword ptr [ebp + 4]
cmp esi, ebx
je near ptr loc_7c481f
mov ecx, dword ptr [esi + 4]
xor eax, eax
cmp ecx, ebx
push edi
jle short loc_7c47aa
xor ecx, ecx
loc_7c4798:
mov edi, dword ptr [esi + 010h]
inc eax
mov dword ptr [edi + ecx*1 + 0Ch], ebx
mov edi, dword ptr [esi + 4]
add ecx, 010h
cmp eax, edi
jl short loc_7c4798
loc_7c47aa:
mov edi, dword ptr [esi + 014h]
cmp edi, edx
jne short loc_7c481b
mov eax, dword ptr [esi]
test al, 1
jne short loc_7c47e1
test al, 2
jne short loc_7c47ce
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
add esp, 4
loc_7c47ce:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
loc_7c47e1:
mov edx, dword ptr [esi + 020h]
mov dword ptr [esi + 0Ch], ebx
push edx
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 010h], ebx
call near ptr _RtAnimInterpolatorDestroy
mov eax, dword ptr ds:[unk_c9b8cc]
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push eax
call dword ptr [ecx + 0148h]
add esp, 0Ch
cmp edi, ebx
je short loc_7c4817
mov edx, dword ptr ds:[unk_c9b8c8]
mov dword ptr [edx + edi*1 + 4], ebx
loc_7c4817:
mov edx, dword ptr [esp + 014h]
loc_7c481b:
mov dword ptr [ebp + 4], ebx
pop edi
loc_7c481f:
mov dword ptr [ebp], 0FFFFFFFFh
pop esi
pop ebp
mov eax, edx
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
