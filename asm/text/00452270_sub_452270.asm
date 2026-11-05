.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
extern __ftol2:near
extern sub_44e000:near
extern sub_450fb0:near
extern unk_859000:byte
extern unk_96ea98:byte
extern unk_96eab8:byte
extern unk_96eac0:byte
extern unk_96eac1:byte
extern unk_96ec40:byte
extern unk_96ec80:byte
extern unk_96ed80:byte
extern unk_96ee80:byte
extern unk_96ef80:byte
extern unk_96ef84:byte
extern unk_96ef88:byte
extern unk_96f031:byte
extern unk_977b7c:byte
extern unk_977b7e:byte
public sub_452270
public loc_452283
public loc_4522c7
public loc_452310
public loc_4524cc
public loc_4524e0
public loc_4524e2
public loc_4524f5
public loc_452506
public loc_452518
public loc_452522
public loc_452538
public loc_452547
public loc_45254f
public loc_452555
public loc_45255d
public loc_452565
public loc_45256d
public loc_452575
public loc_45257f
public loc_4525f0
public loc_452623
public loc_452650
public loc_45267b
public loc_452690
public loc_4526a8
public loc_452700
public loc_452742
public loc_452745
.text segment byte public use32 'CODE'
sub_452270:
mov eax, dword ptr [esp + 4]
sub esp, 0Ch
test eax, eax
push edi
mov edi, ecx
je short loc_452283
mov word ptr [eax], 0FFFFh
loc_452283:
mov eax, dword ptr ds:[unk_96ef80]
test eax, eax
je near ptr loc_452745
mov ecx, dword ptr ds:[unk_96ef84]
mov al, cl
add al, 064h
mov byte ptr [esp + 014h], al
mov eax, dword ptr ds:[unk_96eab8]
test eax, eax
jle short loc_4522c7
movzx edx, word ptr ds:[unk_977b7e]
movzx eax, word ptr ds:[unk_977b7c]
imul edx, edx, 01Ch
mov eax, dword ptr [edi + eax*4 + 0804h]
mov dl, byte ptr [eax + edx*1 + 017h]
mov byte ptr [esp + 014h], dl
loc_4522c7:
mov eax, dword ptr ds:[unk_96ef88]
mov dword ptr [edi + ecx*4 + 03548h], eax
mov ecx, dword ptr ds:[unk_96ef80]
imul ecx, ecx, 01Ch
push ebx
push ebp
push esi
push 0
push ecx
call near ptr _ZN10CMemoryMgr6MallocEj
mov edx, dword ptr ds:[unk_96ef84]
mov dword ptr [edi + edx*4 + 0904h], eax
mov edx, dword ptr ds:[unk_96ef80]
add esp, 8
xor ebp, ebp
test edx, edx
jle near ptr loc_4524cc
xor esi, esi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_452310:
fld dword ptr [ebp*4 + unk_96ec80]
mov eax, dword ptr ds:[unk_96ef84]
fld dword ptr [ebp*4 + unk_96ed80]
mov ebx, dword ptr [edi + eax*4 + 0904h]
fld dword ptr [ebp*4 + unk_96ee80]
add ebx, esi
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
fmul dword ptr ds:[unk_859000]
mov word ptr [ebx + 8], ax
call near ptr __ftol2
fmul dword ptr ds:[unk_859000]
mov word ptr [ebx + 0Ah], ax
call near ptr __ftol2
mov word ptr [ebx + 0Ch], ax
mov ecx, dword ptr ds:[unk_96ef84]
mov edx, dword ptr [edi + ecx*4 + 0904h]
mov word ptr [edx + esi*1 + 014h], bp
lea eax, [edx + esi*1 + 012h]
add ecx, 040h
mov word ptr [eax], cx
mov eax, dword ptr ds:[unk_96ef84]
mov ecx, dword ptr [edi + eax*4 + 0904h]
mov byte ptr [ecx + esi*1 + 016h], 0
mov edx, dword ptr ds:[unk_96ef84]
mov eax, dword ptr [edi + edx*4 + 0904h]
mov cl, byte ptr [esp + 020h]
mov byte ptr [eax + esi*1 + 017h], cl
mov edx, dword ptr ds:[unk_96ef84]
mov eax, dword ptr [edi + edx*4 + 0904h]
mov bl, byte ptr [eax + esi*1 + 018h]
lea eax, [eax + esi*1 + 018h]
and bl, 0EFh
mov byte ptr [eax], bl
mov ecx, dword ptr ds:[unk_96ef84]
mov edx, dword ptr [edi + ecx*4 + 0904h]
lea eax, [edx + esi*1 + 018h]
or byte ptr [eax], 020h
mov eax, dword ptr ds:[unk_96ef84]
mov ecx, dword ptr [edi + eax*4 + 0904h]
lea eax, [ecx + esi*1 + 019h]
or byte ptr [eax], 1
mov edx, dword ptr ds:[unk_96ef84]
mov eax, dword ptr [edi + edx*4 + 0904h]
mov bl, byte ptr [eax + esi*1 + 018h]
lea eax, [eax + esi*1 + 018h]
and bl, 0BFh
mov byte ptr [eax], bl
mov ecx, dword ptr ds:[unk_96ef84]
mov edx, dword ptr [edi + ecx*4 + 0904h]
lea eax, [edx + esi*1 + 018h]
and byte ptr [eax], 07Fh
mov eax, dword ptr ds:[unk_96ef84]
mov ecx, dword ptr [edi + eax*4 + 0904h]
lea eax, [ecx + esi*1 + 019h]
and byte ptr [eax], 0FDh
mov edx, dword ptr ds:[unk_96ef84]
mov eax, dword ptr [edi + edx*4 + 0904h]
mov dl, byte ptr [eax + esi*1 + 019h]
mov cl, byte ptr [ebp + unk_96ec40]
lea eax, [eax + esi*1 + 019h]
shl cl, 2
xor cl, dl
and cl, 4
xor dl, cl
mov byte ptr [eax], dl
mov edx, dword ptr ds:[unk_96ef84]
mov eax, dword ptr [edi + edx*4 + 0904h]
mov bl, byte ptr [eax + esi*1 + 019h]
lea eax, [eax + esi*1 + 019h]
or bl, 8
mov byte ptr [eax], bl
mov ecx, dword ptr ds:[unk_96ef84]
mov edx, dword ptr [edi + ecx*4 + 0904h]
lea eax, [edx + esi*1 + 019h]
and byte ptr [eax], 0CFh
mov eax, dword ptr ds:[unk_96ef84]
mov ecx, dword ptr [edi + eax*4 + 0904h]
lea eax, [ecx + esi*1 + 01Ah]
or byte ptr [eax], 0Fh
mov edx, dword ptr ds:[unk_96ef84]
mov eax, dword ptr [edi + edx*4 + 0904h]
mov bl, byte ptr [eax + esi*1 + 01Ah]
lea eax, [eax + esi*1 + 01Ah]
and bl, 0Fh
mov byte ptr [eax], bl
mov ecx, dword ptr ds:[unk_96ef84]
mov edx, dword ptr [edi + ecx*4 + 0904h]
mov word ptr [edx + esi*1 + 0Eh], 07FFEh
mov edx, dword ptr ds:[unk_96ef80]
inc ebp
add esi, 01Ch
cmp ebp, edx
jl near ptr loc_452310
loc_4524cc:
xor ebx, ebx
test edx, edx
jle short loc_452538
mov dword ptr [esp + 020h], offset unk_96eac0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4524e0:
xor ebp, ebp
loc_4524e2:
mov eax, dword ptr [esp + 020h]
mov cl, byte ptr [eax + ebp*1]
test cl, cl
jl short loc_452522
movsx esi, cl
xor eax, eax
lea ecx, [esi + esi*2]
loc_4524f5:
cmp byte ptr [eax + ecx*2 + unk_96eac0], bl
je short loc_452522
inc eax
cmp eax, 6
jl short loc_4524f5
xor eax, eax
loc_452506:
cmp byte ptr [eax + ecx*2 + unk_96eac0], 0
jl short loc_452518
inc eax
cmp eax, 6
jl short loc_452506
jmp short loc_452522
loc_452518:
lea ecx, [esi + esi*2]
mov byte ptr [eax + ecx*2 + unk_96eac0], bl
loc_452522:
inc ebp
cmp ebp, 6
jl short loc_4524e2
mov ecx, dword ptr [esp + 020h]
inc ebx
add ecx, 6
cmp ebx, edx
mov dword ptr [esp + 020h], ecx
jl short loc_4524e0
loc_452538:
xor ebp, ebp
test edx, edx
mov dword ptr [esp + 014h], ebp
jle short loc_45257f
mov eax, offset unk_96eac1
loc_452547:
mov cl, byte ptr [eax - 1]
test cl, cl
jl short loc_45254f
inc ebp
loc_45254f:
cmp byte ptr [eax], 0
jl short loc_452555
inc ebp
loc_452555:
mov cl, byte ptr [eax + 1]
test cl, cl
jl short loc_45255d
inc ebp
loc_45255d:
mov cl, byte ptr [eax + 2]
test cl, cl
jl short loc_452565
inc ebp
loc_452565:
mov cl, byte ptr [eax + 3]
test cl, cl
jl short loc_45256d
inc ebp
loc_45256d:
mov cl, byte ptr [eax + 4]
test cl, cl
jl short loc_452575
inc ebp
loc_452575:
add eax, 6
dec edx
jne short loc_452547
mov dword ptr [esp + 014h], ebp
loc_45257f:
lea esi, [ebp + 0C0h]
lea edx, [esi*4]
push 0
push edx
call near ptr _ZN10CMemoryMgr6MallocEj
mov ecx, dword ptr ds:[unk_96ef84]
xor ebx, ebx
push ebx
push esi
mov dword ptr [edi + ecx*4 + 0B44h], eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov edx, dword ptr ds:[unk_96ef84]
push ebx
push esi
mov dword ptr [edi + edx*4 + 0C64h], eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov ecx, dword ptr ds:[unk_96ef84]
mov dword ptr [edi + ecx*4 + 0D84h], eax
mov eax, dword ptr ds:[unk_96ef80]
add esp, 018h
test eax, eax
mov dword ptr [esp + 010h], ebx
jle near ptr loc_45267b
xor eax, eax
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 020h], offset unk_96eac0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4525f0:
mov edx, dword ptr ds:[unk_96ef84]
mov ecx, dword ptr [edi + edx*4 + 0904h]
mov dx, word ptr [esp + 010h]
mov word ptr [ecx + eax*1 + 010h], dx
mov ecx, dword ptr ds:[unk_96ef84]
mov edx, dword ptr [edi + ecx*4 + 0904h]
mov cl, byte ptr [edx + eax*1 + 018h]
lea eax, [edx + eax*1 + 018h]
and cl, 0F0h
mov byte ptr [eax], cl
xor esi, esi
loc_452623:
mov eax, dword ptr [esp + 020h]
mov cl, byte ptr [eax + esi*1]
test cl, cl
jl short loc_452650
mov edx, dword ptr ds:[unk_96ef84]
lea ebp, [esp + 010h]
push ebp
push edx
movsx ecx, cl
push ecx
lea eax, [edx + 040h]
push eax
push ebx
push eax
call near ptr sub_450fb0
mov ebp, dword ptr [esp + 02Ch]
add esp, 018h
loc_452650:
inc esi
cmp esi, 6
jl short loc_452623
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr ds:[unk_96ef80]
inc ebx
add eax, 01Ch
add edx, 6
cmp ebx, ecx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 020h], edx
jl near ptr loc_4525f0
loc_45267b:
lea ecx, [ebp + 0C0h]
cmp ebp, ecx
mov eax, ebp
jge short loc_4526a8
jmp short loc_452690
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_452690:
mov edx, dword ptr ds:[unk_96ef84]
mov edx, dword ptr [edi + edx*4 + 0B44h]
mov word ptr [edx + eax*4], 0FFFFh
inc eax
cmp eax, ecx
jl short loc_452690
loc_4526a8:
mov eax, dword ptr ds:[unk_96ef84]
mov ecx, dword ptr ds:[unk_96ef80]
mov dword ptr [edi + eax*4 + 010A4h], ecx
mov edx, dword ptr ds:[unk_96ef84]
xor esi, esi
mov dword ptr [edi + edx*4 + 011C4h], esi
mov eax, dword ptr ds:[unk_96ef84]
mov ecx, dword ptr ds:[unk_96ef80]
mov dword ptr [edi + eax*4 + 012E4h], ecx
mov edx, dword ptr ds:[unk_96ef84]
mov dword ptr [edi + edx*4 + 01404h], esi
mov eax, dword ptr ds:[unk_96ef84]
mov dword ptr [edi + eax*4 + 01524h], ebp
cmp dword ptr ds:[unk_96eab8], esi
jle short loc_452742
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_452700:
mov ecx, dword ptr ds:[unk_96ef84]
mov dx, word ptr [esi*4 + unk_96ea98]
mov ebx, dword ptr [esi*4 + unk_977b7c]
add ecx, 040h
mov word ptr [esp + 020h], cx
mov word ptr [esp + 022h], dx
mov ebp, dword ptr [esp + 020h]
push ebx
push ebp
mov ecx, edi
call near ptr sub_44e000
push ebp
push ebx
mov ecx, edi
call near ptr sub_44e000
mov eax, dword ptr ds:[unk_96eab8]
inc esi
cmp esi, eax
jl short loc_452700
loc_452742:
pop esi
pop ebp
pop ebx
loc_452745:
mov byte ptr ds:[unk_96f031], 0
pop edi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
