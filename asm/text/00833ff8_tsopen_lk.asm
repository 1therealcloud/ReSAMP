.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___doserrno:near
extern __close_lk:near
extern __dosmaperr:near
extern __errno:near
extern __imp__CloseHandle@4:byte
extern __imp__CreateFileA@28:byte
extern __imp__GetFileType@4:byte
extern __imp__GetLastError@0:byte
extern __lseek_lk:near
extern __read_lk:near
extern __set_osfhnd:near
extern sub_833e02:near
extern sub_836201:near
extern unk_c9ac04:byte
extern unk_c9ac08:byte
extern unk_c9b09c:byte
extern unk_c9c300:byte
public __tsopen_lk
public loc_83401c
public loc_834027
public loc_83403d
public loc_834041
public loc_83405b
public loc_834064
public loc_83406b
public loc_83407f
public loc_834099
public loc_83409e
public loc_8340a7
public loc_8340b0
public loc_8340b3
public loc_8340ec
public loc_8340f5
public loc_8340fa
public loc_83410c
public loc_83411e
public loc_834126
public loc_83412f
public loc_834136
public loc_834154
public loc_83416f
public loc_834176
public loc_834182
public loc_83418c
public loc_8341ad
public loc_8341b4
public loc_8341f3
public loc_834202
public loc_83420d
public loc_834216
public loc_834278
public loc_83428d
public loc_83428f
public loc_834290
public loc_834294
public loc_8342c1
public loc_8342d3
.text segment byte public use32 'CODE'
__tsopen_lk:
push ebp
mov ebp, esp
sub esp, 01Ch
mov edx, dword ptr [ebp + 014h]
push ebx
push esi
xor esi, esi
test dl, dl
mov dword ptr [ebp - 01Ch], 0Ch
mov dword ptr [ebp - 018h], esi
jns short loc_83401c
mov dword ptr [ebp - 014h], esi
mov byte ptr [ebp - 1], 010h
jmp short loc_834027
loc_83401c:
and byte ptr [ebp - 1], 0
mov dword ptr [ebp - 014h], 1
loc_834027:
mov eax, 08000h
db 085h,0D0h ; test eax, edx
jne short loc_834041
test dh, 040h
jne short loc_83403d
cmp dword ptr ds:[unk_c9b09c], eax
je short loc_834041
loc_83403d:
or byte ptr [ebp - 1], 080h
loc_834041:
push 3
mov eax, edx
pop ebx
and eax, ebx
sub eax, esi
je short loc_834064
dec eax
je short loc_83405b
dec eax
jne short loc_83407f
mov dword ptr [ebp - 010h], 0C0000000h
jmp short loc_83406b
loc_83405b:
mov dword ptr [ebp - 010h], 040000000h
jmp short loc_83406b
loc_834064:
mov dword ptr [ebp - 010h], 080000000h
loc_83406b:
cmp ecx, 010h
je short loc_8340b0
cmp ecx, 020h
je short loc_8340a7
cmp ecx, 030h
je short loc_83409e
cmp ecx, 040h
je short loc_834099
loc_83407f:
call near ptr __errno
mov dword ptr [eax], 016h
call near ptr ___doserrno
mov dword ptr [eax], esi
or eax, 0FFFFFFFFh
jmp near ptr loc_834290
loc_834099:
mov dword ptr [ebp - 8], ebx
jmp short loc_8340b3
loc_83409e:
mov dword ptr [ebp - 8], 2
jmp short loc_8340b3
loc_8340a7:
mov dword ptr [ebp - 8], 1
jmp short loc_8340b3
loc_8340b0:
mov dword ptr [ebp - 8], esi
loc_8340b3:
mov eax, edx
mov edx, 0700h
and eax, edx
mov ecx, 0400h
cmp eax, ecx
push edi
mov edi, 0100h
jg short loc_8340fa
je short loc_8340f5
cmp eax, esi
je short loc_8340f5
cmp eax, edi
je short loc_8340ec
cmp eax, 0200h
je short loc_834126
cmp eax, 0300h
jne short loc_83410c
mov dword ptr [ebp - 0Ch], 2
jmp short loc_834136
loc_8340ec:
mov dword ptr [ebp - 0Ch], 4
jmp short loc_834136
loc_8340f5:
mov dword ptr [ebp - 0Ch], ebx
jmp short loc_834136
loc_8340fa:
cmp eax, 0500h
je short loc_83412f
cmp eax, 0600h
je short loc_834126
cmp eax, edx
je short loc_83412f
loc_83410c:
call near ptr __errno
mov dword ptr [eax], 016h
call near ptr ___doserrno
mov dword ptr [eax], esi
loc_83411e:
or eax, 0FFFFFFFFh
jmp near ptr loc_83428f
loc_834126:
mov dword ptr [ebp - 0Ch], 5
jmp short loc_834136
loc_83412f:
mov dword ptr [ebp - 0Ch], 1
loc_834136:
mov eax, dword ptr [ebp + 014h]
db 085h,0C7h ; test edi, eax
mov esi, 080h
je short loc_834154
mov ecx, dword ptr ds:[unk_c9ac04]
not ecx
and ecx, dword ptr [ebp + 018h]
test cl, cl
js short loc_834154
xor esi, esi
inc esi
loc_834154:
test al, 040h
je short loc_83416f
or byte ptr [ebp - 0Eh], 1
or esi, 04000000h
cmp dword ptr ds:[unk_c9ac08], 2
jne short loc_83416f
or dword ptr [ebp - 8], 4
loc_83416f:
test ah, 010h
je short loc_834176
or esi, edi
loc_834176:
test al, 020h
je short loc_834182
or esi, 08000000h
jmp short loc_83418c
loc_834182:
test al, 010h
je short loc_83418c
or esi, 010000000h
loc_83418c:
call near ptr sub_833e02
mov edi, eax
or ebx, 0FFFFFFFFh
cmp edi, ebx
jne short loc_8341b4
call near ptr __errno
mov dword ptr [eax], 018h
call near ptr ___doserrno
and dword ptr [eax], 0
loc_8341ad:
mov eax, ebx
jmp near ptr loc_83428f
loc_8341b4:
mov eax, dword ptr [ebp + 8]
push 0
push esi
push dword ptr [ebp - 0Ch]
mov dword ptr [eax], 1
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], edi
lea eax, [ebp - 01Ch]
push eax
push dword ptr [ebp - 8]
push dword ptr [ebp - 010h]
push dword ptr [ebp + 010h]
call dword ptr ds:[__imp__CreateFileA@28]
mov esi, eax
cmp esi, ebx
je short loc_8341f3
push esi
call dword ptr ds:[__imp__GetFileType@4]
test eax, eax
jne short loc_834202
push esi
call dword ptr ds:[__imp__CloseHandle@4]
loc_8341f3:
call dword ptr ds:[__imp__GetLastError@0]
push eax
call near ptr __dosmaperr
pop ecx
jmp short loc_8341ad
loc_834202:
cmp eax, 2
jne short loc_83420d
or byte ptr [ebp - 1], 040h
jmp short loc_834216
loc_83420d:
cmp eax, 3
jne short loc_834216
or byte ptr [ebp - 1], 8
loc_834216:
push esi
push edi
call near ptr __set_osfhnd
or byte ptr [ebp - 1], 1
mov eax, edi
sar eax, 5
lea ebx, [eax*4 + unk_c9c300]
mov eax, edi
and eax, 01Fh
lea esi, [eax + eax*8]
mov al, byte ptr [ebp - 1]
pop ecx
pop ecx
mov ecx, dword ptr [ebx]
shl esi, 2
mov byte ptr [ebp - 1], al
and byte ptr [ebp - 1], 048h
mov byte ptr [esi + ecx*1 + 4], al
jne short loc_834278
test al, al
jns short loc_834278
test byte ptr [ebp + 014h], 2
je short loc_834278
push 2
push -1
push edi
call near ptr __lseek_lk
add esp, 0Ch
cmp eax, -1
mov dword ptr [ebp - 010h], eax
jne short loc_834294
call near ptr ___doserrno
cmp dword ptr [eax], 083h
jne short loc_8342d3
loc_834278:
cmp byte ptr [ebp - 1], 0
jne short loc_83428d
test byte ptr [ebp + 014h], 8
je short loc_83428d
mov eax, dword ptr [ebx]
lea eax, [esi + eax*1 + 4]
or byte ptr [eax], 020h
loc_83428d:
mov eax, edi
loc_83428f:
pop edi
loc_834290:
pop esi
pop ebx
leave
ret
loc_834294:
and byte ptr [ebp - 2], 0
push 1
lea eax, [ebp - 2]
push eax
push edi
call near ptr __read_lk
add esp, 0Ch
test eax, eax
jne short loc_8342c1
cmp byte ptr [ebp - 2], 01Ah
jne short loc_8342c1
push dword ptr [ebp - 010h]
push edi
call near ptr sub_836201
cmp eax, -1
pop ecx
pop ecx
je short loc_8342d3
loc_8342c1:
push 0
push 0
push edi
call near ptr __lseek_lk
add esp, 0Ch
cmp eax, -1
jne short loc_834278
loc_8342d3:
push edi
call near ptr __close_lk
pop ecx
jmp near ptr loc_83411e
.text ends
end
