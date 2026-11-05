.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c14SetTilesStatusEiiiiih:near
extern _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity:near
extern __ftol2:near
extern _rand:near
extern sub_5918e0:near
extern sub_599dc0:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_8d0948:byte
public _ZN10Interior_c17Shop_FurnishEdgesEv
public loc_59a1fd
public loc_59a20c
public loc_59a21f
public loc_59a224
public loc_59a23a
public loc_59a276
public loc_59a285
public loc_59a298
public loc_59a2a0
public loc_59a2b7
public loc_59a2ee
public loc_59a2fd
public loc_59a310
public loc_59a315
public loc_59a32b
public loc_59a341
public loc_59a35a
public loc_59a3b4
public loc_59a3ba
public loc_59a3d9
public loc_59a3e6
public loc_59a400
public loc_59a419
public loc_59a464
public loc_59a46a
public loc_59a471
public loc_59a48a
public loc_59a4da
public loc_59a4e0
public loc_59a4e7
public loc_59a4f4
public loc_59a500
public loc_59a51f
public loc_59a535
public loc_59a540
public loc_59a568
.text segment byte public use32 'CODE'
_ZN10Interior_c17Shop_FurnishEdgesEv:
sub esp, 010h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
movzx ebp, byte ptr [eax + 2]
movzx ebx, byte ptr [eax + 3]
push edi
dec ebp
dec ebx
mov edi, 1
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 032h
jle short loc_59a1fd
mov dword ptr [esp + 010h], 0
jmp short loc_59a21f
loc_59a1fd:
cmp eax, 019h
jle short loc_59a20c
mov dword ptr [esp + 010h], 3
jmp short loc_59a21f
loc_59a20c:
xor ecx, ecx
cmp eax, 0Ah
setle cl
dec ecx
and ecx, 0FFFFFFFDh
add ecx, 9
mov dword ptr [esp + 010h], ecx
loc_59a21f:
cmp ebp, 1
jle short loc_59a23a
loc_59a224:
mov edx, dword ptr [esp + 010h]
push 0
push ebx
push edi
push edx
mov ecx, esi
call near ptr sub_599dc0
add edi, eax
cmp edi, ebp
jl short loc_59a224
loc_59a23a:
dec ebx
mov dword ptr [esp + 018h], ebx
mov edi, 1
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 032h
jle short loc_59a276
mov dword ptr [esp + 010h], 0
jmp short loc_59a298
loc_59a276:
cmp eax, 019h
jle short loc_59a285
mov dword ptr [esp + 010h], 3
jmp short loc_59a298
loc_59a285:
xor ecx, ecx
cmp eax, 0Ah
setle cl
dec ecx
and ecx, 0FFFFFFFDh
add ecx, 9
mov dword ptr [esp + 010h], ecx
loc_59a298:
cmp ebx, 1
jl short loc_59a2b7
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_59a2a0:
mov edx, dword ptr [esp + 010h]
push 1
push edi
push 0
push edx
mov ecx, esi
call near ptr sub_599dc0
add edi, eax
cmp edi, ebx
jle short loc_59a2a0
loc_59a2b7:
mov edi, 1
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 032h
jle short loc_59a2ee
mov dword ptr [esp + 010h], 0
jmp short loc_59a310
loc_59a2ee:
cmp eax, 019h
jle short loc_59a2fd
mov dword ptr [esp + 010h], 3
jmp short loc_59a310
loc_59a2fd:
xor ecx, ecx
cmp eax, 0Ah
setle cl
dec ecx
and ecx, 0FFFFFFFDh
add ecx, 9
mov dword ptr [esp + 010h], ecx
loc_59a310:
cmp ebx, 1
jl short loc_59a32b
loc_59a315:
mov edx, dword ptr [esp + 010h]
push 3
push edi
push ebp
push edx
mov ecx, esi
call near ptr sub_599dc0
add edi, eax
cmp edi, ebx
jle short loc_59a315
loc_59a32b:
dec ebp
mov edi, 1
cmp ebp, edi
mov dword ptr [esp + 01Ch], ebp
mov dword ptr [esp + 010h], edi
jl near ptr loc_59a3e6
loc_59a341:
mov ecx, dword ptr [esi + 014h]
mov al, byte ptr [ecx + 0Ah]
cmp al, 0FFh
je short loc_59a35a
movsx eax, al
cmp edi, eax
jl short loc_59a35a
movsx ecx, byte ptr [ecx + 0Bh]
cmp edi, ecx
jle short loc_59a3ba
loc_59a35a:
cmp dword ptr ds:[unk_8d0948], 1
jle short loc_59a3b4
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 03Ch
jle short loc_59a3b4
fild dword ptr [esp + 018h]
push 0
push 2
sub esp, 8
fstp dword ptr [esp + 4]
mov ecx, esi
fild dword ptr [esp + 020h]
fstp dword ptr [esp]
push 8
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
mov dword ptr ds:[unk_8d0948], 0
loc_59a3b4:
inc dword ptr ds:[unk_8d0948]
loc_59a3ba:
push 1
push edi
mov ecx, esi
call near ptr sub_5918e0
test eax, eax
jne short loc_59a3d9
push eax
push 2
push 1
push 1
push 1
push edi
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
loc_59a3d9:
inc edi
cmp edi, ebp
mov dword ptr [esp + 010h], edi
jle near ptr loc_59a341
loc_59a3e6:
mov edi, 2
dec ebx
cmp ebx, edi
mov dword ptr [esp + 010h], edi
jl near ptr loc_59a4f4
mov edx, dword ptr ds:[unk_8d0948]
mov edi, edi
loc_59a400:
mov ecx, dword ptr [esi + 014h]
mov al, byte ptr [ecx + 6]
cmp al, 0FFh
je short loc_59a419
movsx eax, al
cmp edi, eax
jl short loc_59a419
movsx ecx, byte ptr [ecx + 7]
cmp edi, ecx
jle short loc_59a471
loc_59a419:
cmp edx, 1
jle short loc_59a46a
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 03Ch
jle short loc_59a464
fild dword ptr [esp + 010h]
push 0
push 3
push ecx
fstp dword ptr [esp]
push 03F800000h
push 8
mov ecx, esi
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
xor edx, edx
jmp short loc_59a46a
loc_59a464:
mov edx, dword ptr ds:[unk_8d0948]
loc_59a46a:
inc edx
mov dword ptr ds:[unk_8d0948], edx
loc_59a471:
mov ecx, dword ptr [esi + 014h]
mov al, byte ptr [ecx + 8]
cmp al, 0FFh
je short loc_59a48a
movsx eax, al
cmp edi, eax
jl short loc_59a48a
movsx ecx, byte ptr [ecx + 9]
cmp edi, ecx
jle short loc_59a4e7
loc_59a48a:
cmp edx, 1
jle short loc_59a4e0
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 03Ch
jle short loc_59a4da
fild dword ptr [esp + 010h]
push 0
push 1
sub esp, 8
fstp dword ptr [esp + 4]
mov ecx, esi
fild dword ptr [esp + 02Ch]
fstp dword ptr [esp]
push 8
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
xor edx, edx
jmp short loc_59a4e0
loc_59a4da:
mov edx, dword ptr ds:[unk_8d0948]
loc_59a4e0:
inc edx
mov dword ptr ds:[unk_8d0948], edx
loc_59a4e7:
inc edi
cmp edi, ebx
mov dword ptr [esp + 010h], edi
jle near ptr loc_59a400
loc_59a4f4:
dec ebp
mov edi, 2
cmp ebp, edi
jl short loc_59a535
mov edi, edi
loc_59a500:
push 2
push edi
mov ecx, esi
call near ptr sub_5918e0
test eax, eax
jne short loc_59a51f
push eax
push 2
push 1
push 1
push 2
push edi
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
loc_59a51f:
push 0
push 3
push 1
push 1
push ebx
push edi
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
inc edi
cmp edi, ebp
jle short loc_59a500
loc_59a535:
dec ebx
mov edi, 3
cmp ebx, edi
jl short loc_59a568
nop
loc_59a540:
push 0
push 3
push 1
push 1
push edi
push 2
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
push 0
push 3
push 1
push 1
push edi
push ebp
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
inc edi
cmp edi, ebx
jle short loc_59a540
loc_59a568:
push 0
push 3
push 1
add ebp, -3
push ebp
push 3
push 3
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
