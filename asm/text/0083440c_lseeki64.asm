.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___doserrno:near
extern __errno:near
extern __lseeki64_lk:near
extern __try:near
extern sub_833d6d:near
extern sub_8344a4:near
extern sub_8344ac:near
extern unk_88ddb8:byte
extern unk_c9c2fc:byte
extern unk_c9c300:byte
public __lseeki64
public loc_834475
public loc_834490
.text segment byte public use32 'CODE'
__lseeki64:
push 010h
push offset unk_88ddb8
call near ptr __try
mov ebx, dword ptr [ebp + 8]
cmp ebx, dword ptr ds:[unk_c9c2fc]
jae near ptr sub_8344ac
mov eax, ebx
sar eax, 5
lea edi, [eax*4 + unk_c9c300]
mov eax, ebx
and eax, 01Fh
lea esi, [eax + eax*8]
shl esi, 2
mov eax, dword ptr [edi]
test byte ptr [eax + esi*1 + 4], 1
db 074h,065h ; je 0x8344ac
push ebx
call near ptr sub_833d6d
pop ecx
and dword ptr [ebp - 4], 0
mov eax, dword ptr [edi]
test byte ptr [eax + esi*1 + 4], 1
je short loc_834475
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push ebx
call near ptr __lseeki64_lk
add esp, 010h
mov dword ptr [ebp - 020h], eax
mov dword ptr [ebp - 01Ch], edx
jmp short loc_834490
loc_834475:
call near ptr __errno
mov dword ptr [eax], 9
call near ptr ___doserrno
and dword ptr [eax], 0
or dword ptr [ebp - 020h], 0FFFFFFFFh
or dword ptr [ebp - 01Ch], 0FFFFFFFFh
loc_834490:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_8344a4
mov eax, dword ptr [ebp - 020h]
mov edx, dword ptr [ebp - 01Ch]
db 0EBh,023h ; jmp 0x8344c4
mov ebx, dword ptr [ebp + 8]
.text ends
end
