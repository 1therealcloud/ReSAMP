.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __clrfp:near
extern __imp__RaiseException@16:byte
extern __statfp:near
public __raise_exc
public loc_82e0a5
public loc_82e0b8
public loc_82e0ca
public loc_82e0dd
public loc_82e0f0
public loc_82e161
public loc_82e16c
public loc_82e177
public loc_82e181
public loc_82e18b
public loc_82e1b0
public loc_82e1bc
public loc_82e1c6
public loc_82e1ca
public loc_82e1d0
public loc_82e1ee
public loc_82e1fb
public loc_82e206
public loc_82e208
public loc_82e27a
public loc_82e283
public loc_82e28c
public loc_82e295
public loc_82e29d
public loc_82e2bb
public loc_82e2cb
public loc_82e2d9
public loc_82e2dd
public loc_82e2df
public loc_82e2f6
public loc_82e302
public loc_82e30c
public loc_82e30e
.text segment byte public use32 'CODE'
__raise_exc:
push ebp
mov ebp, esp
mov ecx, dword ptr [ebp + 8]
xor eax, eax
mov dword ptr [ecx + 4], eax
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [ebp + 8]
push ebx
xor ebx, ebx
mov dword ptr [ecx + 0Ch], eax
mov cl, byte ptr [ebp + 010h]
push esi
inc ebx
test cl, 010h
push edi
je short loc_82e0a5
mov eax, dword ptr [ebp + 8]
or dword ptr [eax + 4], ebx
mov dword ptr [ebp + 010h], 0C000008Fh
loc_82e0a5:
test cl, 2
je short loc_82e0b8
mov eax, dword ptr [ebp + 8]
or dword ptr [eax + 4], 2
mov dword ptr [ebp + 010h], 0C0000093h
loc_82e0b8:
db 084h,0CBh ; test bl, cl
je short loc_82e0ca
mov eax, dword ptr [ebp + 8]
or dword ptr [eax + 4], 4
mov dword ptr [ebp + 010h], 0C0000091h
loc_82e0ca:
test cl, 4
je short loc_82e0dd
mov eax, dword ptr [ebp + 8]
or dword ptr [eax + 4], 8
mov dword ptr [ebp + 010h], 0C000008Eh
loc_82e0dd:
test cl, 8
je short loc_82e0f0
mov eax, dword ptr [ebp + 8]
or dword ptr [eax + 4], 010h
mov dword ptr [ebp + 010h], 0C0000090h
loc_82e0f0:
mov esi, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [esi]
mov eax, dword ptr [ebp + 8]
shl ecx, 4
not ecx
xor ecx, dword ptr [eax + 8]
push 2
and ecx, 010h
xor dword ptr [eax + 8], ecx
mov ecx, dword ptr [esi]
mov eax, dword ptr [ebp + 8]
shl ecx, 1
not ecx
xor ecx, dword ptr [eax + 8]
pop edi
and ecx, 8
xor dword ptr [eax + 8], ecx
mov ecx, dword ptr [esi]
mov eax, dword ptr [ebp + 8]
shr ecx, 1
not ecx
xor ecx, dword ptr [eax + 8]
and ecx, 4
xor dword ptr [eax + 8], ecx
mov ecx, dword ptr [esi]
mov eax, dword ptr [ebp + 8]
shr ecx, 3
not ecx
xor ecx, dword ptr [eax + 8]
and ecx, edi
xor dword ptr [eax + 8], ecx
mov ecx, dword ptr [esi]
mov eax, dword ptr [ebp + 8]
shr ecx, 5
not ecx
xor ecx, dword ptr [eax + 8]
and ecx, ebx
xor dword ptr [eax + 8], ecx
call near ptr __statfp
db 084h,0C3h ; test bl, al
je short loc_82e161
mov ecx, dword ptr [ebp + 8]
or dword ptr [ecx + 0Ch], 010h
loc_82e161:
test al, 4
je short loc_82e16c
mov ecx, dword ptr [ebp + 8]
or dword ptr [ecx + 0Ch], 8
loc_82e16c:
test al, 8
je short loc_82e177
mov ecx, dword ptr [ebp + 8]
or dword ptr [ecx + 0Ch], 4
loc_82e177:
test al, 010h
je short loc_82e181
mov ecx, dword ptr [ebp + 8]
or dword ptr [ecx + 0Ch], edi
loc_82e181:
test al, 020h
je short loc_82e18b
mov eax, dword ptr [ebp + 8]
or dword ptr [eax + 0Ch], ebx
loc_82e18b:
mov eax, dword ptr [esi]
mov ecx, 0C00h
and eax, ecx
je short loc_82e1ca
cmp eax, 0400h
je short loc_82e1bc
cmp eax, 0800h
je short loc_82e1b0
cmp eax, ecx
jne short loc_82e1d0
mov eax, dword ptr [ebp + 8]
or dword ptr [eax], 3
jmp short loc_82e1d0
loc_82e1b0:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax]
and ecx, 0FFFFFFFEh
or ecx, edi
jmp short loc_82e1c6
loc_82e1bc:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax]
and ecx, 0FFFFFFFDh
or ecx, ebx
loc_82e1c6:
mov dword ptr [eax], ecx
jmp short loc_82e1d0
loc_82e1ca:
mov eax, dword ptr [ebp + 8]
and dword ptr [eax], 0FFFFFFFCh
loc_82e1d0:
mov eax, dword ptr [esi]
mov ecx, 0300h
and eax, ecx
je short loc_82e1fb
cmp eax, 0200h
je short loc_82e1ee
cmp eax, ecx
jne short loc_82e208
mov eax, dword ptr [ebp + 8]
and dword ptr [eax], 0FFFFFFE3h
jmp short loc_82e208
loc_82e1ee:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax]
and ecx, 0FFFFFFE7h
or ecx, 4
jmp short loc_82e206
loc_82e1fb:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax]
and ecx, 0FFFFFFEBh
or ecx, 8
loc_82e206:
mov dword ptr [eax], ecx
loc_82e208:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp + 014h]
shl ecx, 5
xor ecx, dword ptr [eax]
and ecx, 01FFE0h
xor dword ptr [eax], ecx
mov eax, dword ptr [ebp + 8]
or dword ptr [eax + 020h], ebx
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax + 020h]
and ecx, 0FFFFFFE3h
or ecx, edi
mov dword ptr [eax + 020h], ecx
mov eax, dword ptr [ebp + 018h]
fld qword ptr [eax]
mov eax, dword ptr [ebp + 8]
fstp qword ptr [eax + 010h]
mov eax, dword ptr [ebp + 8]
or dword ptr [eax + 060h], ebx
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax + 060h]
and ecx, 0FFFFFFE3h
or ecx, edi
mov edi, dword ptr [ebp + 01Ch]
mov dword ptr [eax + 060h], ecx
fld qword ptr [edi]
mov eax, dword ptr [ebp + 8]
fstp qword ptr [eax + 050h]
call near ptr __clrfp
lea eax, [ebp + 8]
push eax
push ebx
push 0
push dword ptr [ebp + 010h]
call dword ptr ds:[__imp__RaiseException@16]
mov eax, dword ptr [ebp + 8]
test byte ptr [eax + 8], 010h
je short loc_82e27a
and dword ptr [esi], 0FFFFFFFEh
loc_82e27a:
test byte ptr [eax + 8], 8
je short loc_82e283
and dword ptr [esi], 0FFFFFFFBh
loc_82e283:
test byte ptr [eax + 8], 4
je short loc_82e28c
and dword ptr [esi], 0FFFFFFF7h
loc_82e28c:
test byte ptr [eax + 8], 2
je short loc_82e295
and dword ptr [esi], 0FFFFFFEFh
loc_82e295:
test byte ptr [eax + 8], bl
je short loc_82e29d
and dword ptr [esi], 0FFFFFFDFh
loc_82e29d:
mov ecx, dword ptr [eax]
and ecx, 3
sub ecx, 0
mov edx, 0FFFFF3FFh
je short loc_82e2dd
dec ecx
je short loc_82e2cb
dec ecx
je short loc_82e2bb
dec ecx
jne short loc_82e2df
or byte ptr [esi + 1], 0Ch
jmp short loc_82e2df
loc_82e2bb:
mov ecx, dword ptr [esi]
and ecx, 0FFFFFBFFh
or ecx, 0800h
jmp short loc_82e2d9
loc_82e2cb:
mov ecx, dword ptr [esi]
and ecx, 0FFFFF7FFh
or ecx, 0400h
loc_82e2d9:
mov dword ptr [esi], ecx
jmp short loc_82e2df
loc_82e2dd:
and dword ptr [esi], edx
loc_82e2df:
mov ecx, dword ptr [eax]
shr ecx, 2
and ecx, 7
sub ecx, 0
je short loc_82e302
dec ecx
je short loc_82e2f6
dec ecx
jne short loc_82e30e
and dword ptr [esi], edx
jmp short loc_82e30e
loc_82e2f6:
mov ecx, dword ptr [esi]
and ecx, edx
or ecx, 0200h
jmp short loc_82e30c
loc_82e302:
mov ecx, dword ptr [esi]
and ecx, edx
or ecx, 0300h
loc_82e30c:
mov dword ptr [esi], ecx
loc_82e30e:
fld qword ptr [eax + 050h]
fstp qword ptr [edi]
pop edi
pop esi
pop ebx
pop ebp
ret
.text ends
end
