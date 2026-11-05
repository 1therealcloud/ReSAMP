.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859044:byte
public sub_4cf3e0
public loc_4cf402
public loc_4cf425
public loc_4cf42e
public loc_4cf44f
public loc_4cf451
public loc_4cf470
public loc_4cf483
public loc_4cf491
public loc_4cf4b2
public loc_4cf4d6
public loc_4cf4da
.text segment byte public use32 'CODE'
sub_4cf3e0:
sub esp, 010h
xor eax, eax
cmp word ptr [ecx + 8], ax
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [ecx + 010h], eax
mov dword ptr [esp + 8], eax
jle near ptr loc_4cf4d6
push ebx
push ebp
push esi
mov dword ptr [esp + 0Ch], eax
push edi
loc_4cf402:
mov eax, dword ptr [esp + 010h]
mov edi, dword ptr [ecx + 4]
mov dl, byte ptr [edi + eax*1 + 4]
add edi, eax
movsx eax, word ptr [edi + 6]
shr dl, 1
dec eax
test dl, 1
je short loc_4cf425
mov edx, dword ptr [edi + 8]
shl eax, 4
add eax, edx
jmp short loc_4cf42e
loc_4cf425:
mov edx, dword ptr [edi + 8]
lea eax, [eax + eax*4]
lea eax, [edx + eax*2]
loc_4cf42e:
movsx eax, word ptr [eax + 8]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859044]
fcom dword ptr [ecx + 010h]
fnstsw ax
test ah, 041h
jne short loc_4cf44f
fstp dword ptr [ecx + 010h]
jmp short loc_4cf451
loc_4cf44f:
fstp st(0)
loc_4cf451:
movsx eax, word ptr [edi + 6]
dec eax
cmp eax, 1
jl short loc_4cf4b2
lea esi, [eax + eax*4]
mov edx, eax
shl esi, 1
shl edx, 4
mov dword ptr [esp + 014h], eax
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4cf470:
mov bl, byte ptr [edi + 4]
mov eax, dword ptr [edi + 8]
shr bl, 1
and bl, 1
lea ecx, [edx + eax*1]
jne short loc_4cf483
lea ecx, [esi + eax*1]
loc_4cf483:
test bl, bl
lea ebp, [edx + eax*1 - 010h]
jne short loc_4cf4da
lea ebp, [esi + eax*1 - 0Ah]
add eax, esi
loc_4cf491:
mov cx, word ptr [ecx + 8]
sub cx, word ptr [ebp + 8]
sub edx, 010h
mov word ptr [eax + 8], cx
mov eax, dword ptr [esp + 014h]
sub esi, 0Ah
dec eax
mov dword ptr [esp + 014h], eax
jne short loc_4cf470
mov ecx, dword ptr [esp + 01Ch]
loc_4cf4b2:
mov eax, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 010h]
movsx edx, word ptr [ecx + 8]
inc eax
add edi, 0Ch
cmp eax, edx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 010h], edi
jl near ptr loc_4cf402
pop edi
pop esi
pop ebp
pop ebx
loc_4cf4d6:
add esp, 010h
ret
loc_4cf4da:
add eax, edx
jmp short loc_4cf491
db 090h,090h
.text ends
end
