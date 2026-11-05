.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexLeaveAnyCar@@6B@:byte
extern CPathNode__GetCoors:near
extern CTask_858EB0__constructor:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN5CTasknwEj:near
extern _eh_handler_433ea0:near
extern sub_412970:near
extern sub_433280:near
extern unk_858b44:byte
extern unk_858ca0:byte
extern unk_96f854:byte
public sub_433ea0
public loc_433fac
public loc_433fec
public loc_433ffd
public loc_434002
public loc_434009
public loc_43404e
public loc_434061
public loc_4340ea
public loc_4340ec
public loc_43410c
public loc_434117
public loc_434151
public loc_434153
public loc_43416f
public loc_434188
public loc_4341ad
.text segment byte public use32 'CODE'
sub_433ea0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_433ea0
push eax
mov dword ptr fs:[0], esp
sub esp, 030h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 04Ch]
mov eax, dword ptr [esi + 0394h]
movzx ecx, ax
mov edx, dword ptr [ecx*4 + unk_96f854]
test edx, edx
push edi
je near ptr loc_434188
mov ecx, dword ptr [esi + 0390h]
movzx edx, cx
mov edi, dword ptr [edx*4 + unk_96f854]
test edi, edi
je near ptr loc_434188
mov dword ptr [esp + 050h], eax
mov ebp, dword ptr [esp + 050h]
shr ebp, 010h
imul ebp, ebp, 01Ch
movzx eax, ax
add ebp, dword ptr [eax*4 + unk_96f854]
mov eax, ecx
mov edi, eax
shr edi, 010h
imul edi, edi, 01Ch
movzx ecx, ax
mov edx, dword ptr [ecx*4 + unk_96f854]
mov dword ptr [esp + 050h], eax
mov al, byte ptr [esi + 03BAh]
mov bl, 02Dh
add edi, edx
db 03Ah,0C3h ; cmp al, bl
jne near ptr loc_434002
lea edx, [esp + 028h]
push edx
mov ecx, ebp
call near ptr CPathNode__GetCoors
mov eax, dword ptr [eax + 4]
lea ecx, [esp + 01Ch]
push ecx
mov ecx, ebp
mov dword ptr [esp + 054h], eax
call near ptr CPathNode__GetCoors
mov edx, dword ptr [eax]
mov eax, dword ptr [esp + 050h]
lea ecx, [esp + 01Ch]
push ecx
mov ecx, edi
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 034h], 0
call near ptr CPathNode__GetCoors
mov edx, dword ptr [eax + 4]
lea eax, [esp + 010h]
push eax
mov ecx, edi
mov dword ptr [esp + 054h], edx
call near ptr CPathNode__GetCoors
mov ecx, dword ptr [eax]
mov eax, dword ptr [esi + 014h]
test eax, eax
mov edx, dword ptr [esp + 050h]
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], 0
lea ecx, [eax + 030h]
jne short loc_433ffd
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_433fac:
fld dword ptr [ecx + 4]
mov eax, dword ptr [eax]
lea ecx, [esp + 010h]
fstp dword ptr [esp + 014h]
push ecx
lea edx, [esp + 020h]
mov dword ptr [esp + 014h], eax
push edx
lea eax, [esp + 030h]
push eax
mov dword ptr [esp + 024h], 0
call near ptr sub_412970
fcomp dword ptr ds:[unk_858b44]
add esp, 0Ch
fnstsw ax
test ah, 5
jp short loc_433fec
mov byte ptr [esi + 03BAh], 031h
loc_433fec:
cmp byte ptr [esi + 03BAh], bl
jne short loc_434002
lea ecx, [esp + 028h]
push ecx
mov ecx, edi
jmp short loc_434009
loc_433ffd:
add eax, 030h
jmp short loc_433fac
loc_434002:
lea ecx, [esp + 028h]
push ecx
mov ecx, ebp
loc_434009:
call near ptr CPathNode__GetCoors
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esp + 060h]
push eax
mov eax, dword ptr [esp + 060h]
push eax
mov eax, dword ptr [esp + 060h]
push eax
mov eax, dword ptr [esp + 060h]
push eax
push edx
push ecx
xor ebx, ebx
push ebx
push esi
call near ptr sub_433280
mov al, byte ptr [esi + 03D0h]
add esp, 020h
cmp al, 8
movzx eax, al
jb short loc_43404e
mov eax, 8
loc_43404e:
mov byte ptr [esi + 03D0h], al
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
lea edi, [eax + 030h]
jne short loc_434061
lea edi, [esi + 4]
loc_434061:
lea ecx, [esp + 034h]
push ecx
mov ecx, ebp
call near ptr CPathNode__GetCoors
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [eax]
fsub dword ptr [edi]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fsqrt
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp near ptr loc_4341ad
mov dl, byte ptr [esi + 03DCh]
mov cl, byte ptr [esi + 0428h]
mov eax, dword ptr [esi + 0460h]
or dl, 2
and cl, 0AFh
cmp eax, ebx
mov byte ptr [esi + 03BAh], 0Bh
mov byte ptr [esi + 03DCh], dl
mov byte ptr [esi + 0428h], cl
je short loc_43410c
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 050h], eax
cmp eax, ebx
mov dword ptr [esp + 048h], ebx
je short loc_4340ea
push ebx
push 1
push ebx
mov ecx, eax
call near ptr CTask_858EB0__constructor
jmp short loc_4340ec
loc_4340ea:
xor eax, eax
loc_4340ec:
mov edx, dword ptr [esi + 0460h]
mov ecx, dword ptr [edx + 047Ch]
push ebx
push 3
push eax
add ecx, 4
mov dword ptr [esp + 054h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
loc_43410c:
lea edi, [esi + 0464h]
mov ebp, 8
loc_434117:
cmp dword ptr [edi], ebx
je short loc_43416f
push 014h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 050h], esi
cmp esi, ebx
mov dword ptr [esp + 048h], 1
je short loc_434151
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset ??_7CTaskComplexLeaveAnyCar@@6B@
mov dword ptr [esi + 0Ch], ebx
mov byte ptr [esi + 010h], 1
mov byte ptr [esi + 011h], 0
jmp short loc_434153
loc_434151:
xor esi, esi
loc_434153:
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + 047Ch]
push ebx
push 3
push esi
add ecx, 4
mov dword ptr [esp + 054h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
loc_43416f:
add edi, 4
dec ebp
jne short loc_434117
pop edi
pop esi
pop ebp
pop ebx
mov ecx, dword ptr [esp + 030h]
mov dword ptr fs:[0], ecx
add esp, 03Ch
ret
loc_434188:
mov ecx, dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 058h]
mov eax, dword ptr [esp + 054h]
mov byte ptr [esi + 03BAh], 0Bh
mov dword ptr [ecx], 0
mov dword ptr [edx], 0
mov dword ptr [eax], 0
loc_4341ad:
mov ecx, dword ptr [esp + 040h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 03Ch
ret
.text ends
end
