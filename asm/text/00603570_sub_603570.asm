.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN7CMatrix8SetScaleEf:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _eh_handler_603570:near
extern sub_5ea220:near
extern sub_6f9f60:near
extern unk_c3a200:byte
extern unk_c3a220:byte
public sub_603570
public loc_6035bf
public loc_6035c7
public loc_60360c
public loc_603618
public loc_60361b
public loc_603680
public loc_603698
public loc_6036a4
public loc_6036ac
public loc_6036e6
public loc_6036f7
public loc_603705
.text segment byte public use32 'CODE'
sub_603570:
push -1
push offset _eh_handler_603570
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 05Ch
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push ebx
push ebp
mov ebp, dword ptr [ecx + 8]
xor ebx, ebx
xor eax, eax
cmp ebp, ebx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 0Ch], 07F7FFFFFh
mov dword ptr [esp + 014h], ecx
je near ptr loc_603705
push esi
mov eax, ebp
push edi
imul eax, eax, 07C4h
mov edi, dword ptr [esp + 07Ch]
jmp short loc_6035c7
loc_6035bf:
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 020h]
loc_6035c7:
mov edx, dword ptr [ecx + 4]
dec ebp
sub eax, 07C4h
test byte ptr [edx + ebp*1], 080h
mov dword ptr [esp + 020h], eax
jne near ptr loc_6036f7
mov esi, dword ptr [ecx]
add esi, eax
je near ptr loc_6036f7
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
cmp eax, ebx
je short loc_60360c
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0E9h
je near ptr loc_6036f7
loc_60360c:
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_603618
add eax, 030h
jmp short loc_60361b
loc_603618:
lea eax, [esi + 4]
loc_60361b:
fld dword ptr [edi]
fsub dword ptr [eax]
fld dword ptr [edi + 4]
fsub dword ptr [eax + 4]
fld dword ptr [edi + 8]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp near ptr loc_6036f7
push edi
call near ptr sub_6f9f60
lea eax, [eax + eax*8]
mov cl, byte ptr [eax*4 + unk_c3a220]
lea eax, [eax*4 + unk_c3a200]
add esp, 4
db 03Ah,0CBh ; cmp cl, bl
je short loc_6036ac
movsx edx, word ptr [esi + 022h]
xor ecx, ecx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_603680:
cmp edx, dword ptr [eax + ecx*4]
je short loc_6036ac
inc ecx
cmp ecx, 4
jl short loc_603680
cmp byte ptr [eax + 020h], bl
mov edx, dword ptr [esi + 0598h]
je short loc_6036ac
xor ecx, ecx
loc_603698:
cmp dword ptr [eax + ecx*4], -2
jne short loc_6036a4
cmp dword ptr [eax + ecx*4 + 010h], edx
je short loc_6036ac
loc_6036a4:
inc ecx
cmp ecx, 4
jl short loc_603698
jmp short loc_6036f7
loc_6036ac:
mov dword ptr [esp + 064h], ebx
mov dword ptr [esp + 068h], ebx
push 03F800000h
lea ecx, [esp + 028h]
mov dword ptr [esp + 078h], ebx
call near ptr _ZN7CMatrix8SetScaleEf
push esi
push ebx
lea eax, [esp + 02Ch]
push eax
push edi
call near ptr sub_5ea220
add esp, 010h
test al, al
je short loc_6036e6
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], esi
loc_6036e6:
lea ecx, [esp + 024h]
mov dword ptr [esp + 074h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_6036f7:
cmp ebp, ebx
jne near ptr loc_6035bf
mov eax, dword ptr [esp + 018h]
pop edi
pop esi
loc_603705:
mov ecx, dword ptr [esp + 064h]
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 068h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
