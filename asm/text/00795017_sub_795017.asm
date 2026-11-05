.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXGetTargetDescByName@12:near
extern sub_79270f:near
extern sub_793cee:near
extern sub_793eb2:near
public sub_795017
public loc_795092
public loc_79509f
public loc_7950a8
public loc_7950c6
public loc_7950ca
public loc_7950cf
public loc_7950d8
public loc_7950f2
public loc_79510c
public loc_795125
public loc_795138
public loc_795158
public loc_79515c
public loc_795183
public loc_7951b8
public loc_7951c3
public loc_7951c7
public loc_7951cf
public loc_7951d5
public loc_7951da
public loc_7951dd
.text segment byte public use32 'CODE'
sub_795017:
push ebp
mov ebp, esp
sub esp, 020h
push ebx
mov ebx, dword ptr [ebp + 8]
push esi
push edi
mov edi, dword ptr [ebp + 0Ch]
xor esi, esi
cmp edi, esi
mov dword ptr [ebp - 8], ecx
mov dword ptr [ebp - 4], esi
je near ptr loc_7950d8
mov eax, dword ptr [ebx + 01Ch]
cmp eax, esi
je near ptr loc_7950d8
lea ecx, [ebp - 014h]
push ecx
push esi
push dword ptr [eax + 018h]
call near ptr _D3DXGetTargetDescByName@12
test eax, eax
jl short loc_79509f
lea eax, [ebp - 020h]
push eax
push esi
push dword ptr [edi + 018h]
call near ptr _D3DXGetTargetDescByName@12
test eax, eax
jl short loc_79509f
mov eax, dword ptr [ebp - 01Ch]
cmp dword ptr [ebp - 010h], eax
je near ptr loc_7950f2
mov ecx, eax
xor ecx, dword ptr [ebp - 010h]
test ecx, 0FFFF0000h
jne near ptr loc_7951d5
mov ecx, 0FFFFh
test dword ptr [ebp - 010h], ecx
je short loc_795092
db 085h,0C1h ; test ecx, eax
jne near ptr loc_7951d5
loc_795092:
and eax, ecx
neg eax
sbb eax, eax
inc eax
inc eax
mov dword ptr [ebp - 4], eax
jmp short loc_7950f2
loc_79509f:
mov eax, dword ptr [ebx + 01Ch]
mov esi, dword ptr [eax + 018h]
mov eax, dword ptr [edi + 018h]
loc_7950a8:
mov dl, byte ptr [eax]
mov cl, dl
cmp dl, byte ptr [esi]
jne short loc_7950ca
test cl, cl
je short loc_7950c6
mov dl, byte ptr [eax + 1]
mov cl, dl
cmp dl, byte ptr [esi + 1]
jne short loc_7950ca
inc eax
inc eax
inc esi
inc esi
test cl, cl
jne short loc_7950a8
loc_7950c6:
xor eax, eax
jmp short loc_7950cf
loc_7950ca:
sbb eax, eax
sbb eax, -1
loc_7950cf:
test eax, eax
je short loc_7950f2
jmp near ptr loc_7951d5
loc_7950d8:
xor eax, eax
cmp dword ptr [ebx + 01Ch], esi
sete al
xor ecx, ecx
cmp edi, esi
sete cl
cmp ecx, eax
je short loc_7950f2
mov dword ptr [ebp - 4], 2
loc_7950f2:
mov edi, dword ptr [ebx + 024h]
test edi, edi
mov eax, dword ptr [ebp + 010h]
mov dword ptr [ebp + 8], eax
je near ptr loc_7951cf
mov eax, dword ptr [ebp + 014h]
and eax, 010h
mov dword ptr [ebp + 010h], eax
loc_79510c:
mov eax, dword ptr [edi + 8]
mov edi, dword ptr [edi + 0Ch]
xor ecx, ecx
test edi, edi
je short loc_795125
mov edx, dword ptr [edi + 8]
cmp dword ptr [edx + 4], 0Bh
jne short loc_795125
mov edi, dword ptr [edi + 0Ch]
inc ecx
loc_795125:
cmp dword ptr [ebp + 010h], 0
je short loc_795138
mov edx, dword ptr [eax + 018h]
test byte ptr [edx + 01Ch], 040h
je near ptr loc_7951c7
loc_795138:
mov edx, dword ptr [ebp + 8]
test edx, edx
je near ptr loc_7951c3
mov esi, dword ptr [eax + 018h]
mov eax, dword ptr [edx + 8]
test eax, eax
mov ebx, dword ptr [esi + 020h]
je short loc_795158
mov eax, dword ptr [eax + 010h]
mov dword ptr [ebp + 0Ch], eax
jmp short loc_79515c
loc_795158:
and dword ptr [ebp + 0Ch], 0
loc_79515c:
test byte ptr [esi + 01Ch], 010h
je short loc_795183
mov ecx, dword ptr [ebp - 8]
push 0
push dword ptr [ebp + 0Ch]
push ebx
call near ptr sub_793eb2
test eax, eax
je short loc_7951d5
push dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 8]
push ebx
call near ptr sub_793cee
add dword ptr [ebp - 4], eax
loc_795183:
test byte ptr [esi + 01Ch], 020h
je short loc_7951b8
push dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 8]
call near ptr sub_79270f
test eax, eax
jne short loc_7951d5
mov ecx, dword ptr [ebp - 8]
push eax
push ebx
push dword ptr [ebp + 0Ch]
call near ptr sub_793eb2
test eax, eax
je short loc_7951d5
mov ecx, dword ptr [ebp - 8]
push ebx
push dword ptr [ebp + 0Ch]
call near ptr sub_793cee
add dword ptr [ebp - 4], eax
loc_7951b8:
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ebp + 8], eax
jmp short loc_7951c7
loc_7951c3:
test ecx, ecx
je short loc_7951d5
loc_7951c7:
test edi, edi
jne near ptr loc_79510c
loc_7951cf:
cmp dword ptr [ebp + 8], 0
je short loc_7951da
loc_7951d5:
or eax, 0FFFFFFFFh
jmp short loc_7951dd
loc_7951da:
mov eax, dword ptr [ebp - 4]
loc_7951dd:
pop edi
pop esi
pop ebx
leave
ret 010h
.text ends
end
