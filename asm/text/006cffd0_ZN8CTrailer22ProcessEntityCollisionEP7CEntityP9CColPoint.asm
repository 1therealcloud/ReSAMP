.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN11CAutomobile22ProcessEntityCollisionEP7CEntityP9CColPoint:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern sub_40fc80:near
extern sub_4185c0:near
extern sub_543490:near
extern unk_871c10:byte
public _ZN8CTrailer22ProcessEntityCollisionEP7CEntityP9CColPoint
public loc_6d0006
public loc_6d0018
public loc_6d0087
public loc_6d008b
public loc_6d00a4
public loc_6d00ce
public loc_6d00e8
public loc_6d0135
public loc_6d014b
public loc_6d015b
public loc_6d0190
public loc_6d01f7
public loc_6d0211
public loc_6d0214
public loc_6d0248
public loc_6d0289
public loc_6d02e0
public loc_6d0317
public loc_6d0336
public loc_6d0346
public loc_6d035f
public loc_6d037a
public loc_6d0381
.text segment byte public use32 'CODE'
_ZN8CTrailer22ProcessEntityCollisionEP7CEntityP9CColPoint:
sub esp, 0144h
push esi
mov esi, ecx
cmp dword ptr [esi + 09ECh], 0C47A0000h
jne short loc_6d0006
mov eax, dword ptr [esp + 0150h]
mov ecx, dword ptr [esp + 014Ch]
push eax
push ecx
mov ecx, esi
call near ptr _ZN11CAutomobile22ProcessEntityCollisionEP7CEntityP9CColPoint
pop esi
add esp, 0144h
ret 8
loc_6d0006:
mov dl, byte ptr [esi + 036h]
and dl, 0F8h
cmp dl, 010h
je short loc_6d0018
or byte ptr [esi + 042Bh], 1
loc_6d0018:
push ebx
push ebp
push edi
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov ebp, dword ptr [eax + 02Ch]
mov edx, dword ptr [esi + 07D8h]
mov edi, dword ptr [esp + 0158h]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esi + 07D4h]
mov dword ptr [esp + 034h], eax
mov eax, dword ptr [esi + 07DCh]
mov dword ptr [esp + 03Ch], eax
mov eax, dword ptr [esi + 09E0h]
mov dword ptr [esp + 038h], edx
mov edx, dword ptr [esi + 07E0h]
mov dword ptr [esp + 044h], eax
mov eax, dword ptr [esi + 040h]
xor ecx, ecx
test ah, 090h
mov dword ptr [esp + 040h], edx
mov edx, dword ptr [esi + 09E4h]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 048h], edx
jne short loc_6d0087
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 3
je short loc_6d0087
cmp al, 2
jne short loc_6d008b
loc_6d0087:
mov byte ptr [ebp + 6], 0
loc_6d008b:
mov eax, dword ptr [esi + 04C4h]
or ebx, 0FFFFFFFFh
cmp eax, edi
mov dword ptr [esp + 010h], ebx
je short loc_6d00a4
cmp dword ptr [esi + 04C8h], edi
jne short loc_6d00ce
loc_6d00a4:
movsx ebx, word ptr [ebp + 4]
mov word ptr [ebp + 4], cx
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov eax, dword ptr [eax + 02Ch]
movsx ecx, word ptr [eax + 4]
mov dword ptr [esp + 010h], ecx
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov edx, dword ptr [eax + 02Ch]
mov word ptr [edx + 4], 0
loc_6d00ce:
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_6d00e8
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_6d00e8:
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [esi + 014h]
push 0
mov dword ptr [esp + 020h], ecx
lea eax, [esp + 038h]
push eax
lea ecx, [esp + 054h]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [esp + 0164h]
push ecx
push edx
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 030h]
push eax
mov eax, dword ptr [esp + 030h]
push eax
push ecx
push edx
call near ptr sub_4185c0
add esp, 020h
test ebx, ebx
mov dword ptr [esp + 01Ch], eax
jl short loc_6d0135
mov word ptr [ebp + 4], bx
loc_6d0135:
mov ebx, dword ptr [esp + 010h]
test ebx, ebx
jl short loc_6d014b
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov eax, dword ptr [eax + 02Ch]
mov word ptr [eax + 4], bx
loc_6d014b:
mov al, byte ptr [ebp + 6]
test al, al
jne short loc_6d015b
mov byte ptr [ebp + 6], 6
jmp near ptr loc_6d0336
loc_6d015b:
lea edx, [esi + 08F8h]
mov dword ptr [esp + 014h], edx
xor eax, eax
lea ecx, [esp + 04Ch]
lea edx, [esi + 08E8h]
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 020h], edx
lea ebp, [esi + 072Ch]
jmp short loc_6d0190
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6d0190:
fld dword ptr [esp + eax*4 + 034h]
lea ecx, [esp + eax*4 + 034h]
fcomp dword ptr ds:[unk_871c10]
fnstsw ax
test ah, 5
jp near ptr loc_6d0289
fld dword ptr [ecx]
fcomp dword ptr [edx - 0114h]
fnstsw ax
test ah, 5
jp near ptr loc_6d0289
mov ebx, dword ptr [esp + 018h]
mov eax, dword ptr [ecx]
mov ecx, dword ptr [esp + 010h]
inc ebx
mov dword ptr [esp + 018h], ebx
lea ebx, [ebp - 8]
push ecx
mov ecx, ebx
mov dword ptr [edx - 0114h], eax
call near ptr sub_40fc80
mov eax, dword ptr [esp + 024h]
mov dl, byte ptr [ebp + 01Dh]
mov byte ptr [eax + esi*1 + 0574h], dl
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
je short loc_6d01f7
cmp al, 4
jne short loc_6d0248
loc_6d01f7:
mov eax, dword ptr [esp + 020h]
push eax
mov ecx, edi
mov dword ptr [eax], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6d0211
add eax, 030h
jmp short loc_6d0214
loc_6d0211:
lea eax, [edi + 4]
loc_6d0214:
fld dword ptr [ebx]
mov ecx, dword ptr [esp + 014h]
fsub dword ptr [eax]
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
fld dword ptr [ebp - 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 02Ch]
fld dword ptr [ebp]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 030h]
mov edx, dword ptr [esp + 030h]
mov dword ptr [ecx + 8], edx
loc_6d0248:
mov al, byte ptr [ebp + 01Bh]
mov byte ptr [esi + 0BAh], al
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 1
jne short loc_6d0289
mov edx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [esi + 048Ch], edi
xor edx, dword ptr [edi + 01Ch]
and edx, 040000000h
xor eax, edx
mov dword ptr [esi + 01Ch], eax
mov ecx, dword ptr [edi + 01Ch]
xor ecx, eax
mov eax, dword ptr [edi + 01Ch]
and ecx, 07FFFFFFFh
xor ecx, eax
mov dword ptr [esi + 01Ch], ecx
loc_6d0289:
mov eax, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 020h]
mov ebx, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
inc eax
add edx, 4
add ebx, 0Ch
add ecx, 02Ch
add ebp, 02Ch
cmp eax, 4
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 010h], ecx
jl near ptr loc_6d0190
lea edx, [esp + 0FCh]
lea ecx, [esi + 0988h]
xor ebp, ebp
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], ecx
lea ebx, [esi + 09E0h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6d02e0:
fld dword ptr [esp + ebp*4 + 044h]
fcomp dword ptr ds:[unk_871c10]
fnstsw ax
test ah, 5
jp short loc_6d0317
fld dword ptr [esp + ebp*4 + 044h]
fcomp dword ptr [ebx]
fnstsw ax
test ah, 5
jp short loc_6d0317
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + ebp*4 + 044h]
inc edx
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [esp + 010h]
push edx
mov dword ptr [ebx], eax
call near ptr sub_40fc80
loc_6d0317:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
inc ebp
add eax, 02Ch
add ecx, 02Ch
add ebx, 4
cmp ebp, 2
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
jl short loc_6d02e0
loc_6d0336:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jg short loc_6d0346
mov eax, dword ptr [esp + 018h]
test eax, eax
jle short loc_6d0381
loc_6d0346:
push edi
mov ecx, esi
call near ptr sub_543490
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 1
je short loc_6d035f
push esi
mov ecx, edi
call near ptr sub_543490
loc_6d035f:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jle short loc_6d0381
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 1
je short loc_6d037a
cmp al, 4
jne short loc_6d0381
test byte ptr [edi + 040h], 4
je short loc_6d0381
loc_6d037a:
or dword ptr [esi + 01Ch], 01000h
loc_6d0381:
mov eax, dword ptr [esp + 01Ch]
pop edi
pop ebp
pop ebx
pop esi
add esp, 0144h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
