.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _RpGeometryIsCorrectlySorted
public loc_75da0e
public loc_75da17
public loc_75da2a
public loc_75da33
public loc_75da4c
public loc_75da5d
public loc_75da65
public loc_75da75
public loc_75da7e
public loc_75da9e
public loc_75dab0
public loc_75dac7
.text segment byte public use32 'CODE'
_RpGeometryIsCorrectlySorted:
push ecx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
xor ebp, ebp
mov dword ptr [esp + 8], ebp
test dword ptr [esi + 8], 01000000h
jne near ptr loc_75dab0
mov eax, dword ptr [esi + 024h]
push 01050Dh
shl eax, 2
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0134h]
add esp, 8
cmp eax, ebp
jne short loc_75da0e
pop esi
xor eax, eax
pop ebp
pop ecx
ret
loc_75da0e:
mov edx, dword ptr [esi + 024h]
xor ecx, ecx
cmp edx, ebp
jle short loc_75da2a
loc_75da17:
mov word ptr [eax + ecx*4], 0FFFFh
mov word ptr [eax + ecx*4 + 2], bp
mov edx, dword ptr [esi + 024h]
inc ecx
cmp ecx, edx
jl short loc_75da17
loc_75da2a:
mov ecx, dword ptr [esi + 010h]
push ebx
cmp ecx, ebp
push edi
jle short loc_75da75
loc_75da33:
mov edx, dword ptr [esi + 02Ch]
lea ecx, [ebp*8]
mov edi, ecx
mov ebx, 3
movsx edx, word ptr [edx + ecx*1 + 6]
lea edx, [eax + edx*4]
loc_75da4c:
mov ecx, dword ptr [esi + 02Ch]
mov cx, word ptr [edi + ecx*1]
cmp cx, word ptr [edx + 2]
jbe short loc_75da5d
mov word ptr [edx + 2], cx
loc_75da5d:
cmp cx, word ptr [edx]
jae short loc_75da65
mov word ptr [edx], cx
loc_75da65:
add edi, 2
dec ebx
jne short loc_75da4c
mov ecx, dword ptr [esi + 010h]
inc ebp
cmp ebp, ecx
jl short loc_75da33
xor ebp, ebp
loc_75da75:
mov edx, dword ptr [esi + 024h]
xor ecx, ecx
cmp edx, ebp
jle short loc_75da9e
loc_75da7e:
xor edi, edi
xor ebx, ebx
mov di, word ptr [eax + ecx*4 + 2]
mov bx, word ptr [eax + ecx*4]
sub edi, ebx
mov ebx, dword ptr [esp + 010h]
inc ecx
lea edi, [ebx + edi*1 + 1]
cmp ecx, edx
mov dword ptr [esp + 010h], edi
jl short loc_75da7e
loc_75da9e:
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [edx + 0138h]
add esp, 4
pop edi
pop ebx
loc_75dab0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esi + 014h]
cmp eax, ecx
mov eax, esi
jle short loc_75dac7
mov ecx, dword ptr [esp + 014h]
pop esi
mov dword ptr [ecx], ebp
pop ebp
pop ecx
ret
loc_75dac7:
mov edx, dword ptr [esp + 014h]
pop esi
pop ebp
mov dword ptr [edx], 1
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
