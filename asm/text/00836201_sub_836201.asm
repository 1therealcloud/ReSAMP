.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___doserrno:near
extern __chkstk:near
extern __errno:near
extern __get_osfhandle:near
extern __imp__GetLastError@0:byte
extern __imp__SetEndOfFile@4:byte
extern __lseek_lk:near
extern __setmode_lk:near
extern __try:near
extern _memset:near
extern sub_82aad4:near
extern sub_82b6c2:near
extern sub_833d6d:near
extern sub_8363b7:near
extern unk_88dec8:byte
extern unk_8e31bc:byte
extern unk_c9c2fc:byte
extern unk_c9c300:byte
public sub_836201
public loc_83627f
public loc_836287
public loc_8362a7
public loc_8362bc
public loc_8362bf
public loc_8362ce
public loc_836316
public loc_83632b
public loc_83632d
public loc_836397
public loc_8363a6
.text segment byte public use32 'CODE'
sub_836201:
push ebp
mov ebp, esp
mov eax, 0100Ch
call near ptr __chkstk
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
push esi
push 1
xor esi, esi
push esi
push dword ptr [ebp + 8]
mov dword ptr [ebp - 4], eax
call near ptr __lseek_lk
or ebx, 0FFFFFFFFh
add esp, 0Ch
cmp eax, ebx
mov dword ptr [ebp - 8], eax
je near ptr loc_83632b
push 2
push esi
push dword ptr [ebp + 8]
call near ptr __lseek_lk
add esp, 0Ch
cmp eax, ebx
je near ptr loc_83632b
push edi
mov edi, dword ptr [ebp + 0Ch]
sub edi, eax
test edi, edi
jle short loc_8362ce
mov ebx, 01000h
push ebx
lea eax, [ebp - 0100Ch]
push esi
push eax
call near ptr _memset
push 08000h
push dword ptr [ebp + 8]
call near ptr __setmode_lk
add esp, 014h
mov dword ptr [ebp - 0Ch], eax
loc_83627f:
cmp edi, ebx
mov eax, ebx
jge short loc_836287
mov eax, edi
loc_836287:
push eax
lea eax, [ebp - 0100Ch]
push eax
push dword ptr [ebp + 8]
call near ptr sub_82b6c2
add esp, 0Ch
cmp eax, -1
je short loc_8362a7
sub edi, eax
test edi, edi
jg short loc_83627f
jmp short loc_8362bf
loc_8362a7:
call near ptr ___doserrno
cmp dword ptr [eax], 5
jne short loc_8362bc
call near ptr __errno
mov dword ptr [eax], 0Dh
loc_8362bc:
or esi, 0FFFFFFFFh
loc_8362bf:
push dword ptr [ebp - 0Ch]
push dword ptr [ebp + 8]
call near ptr __setmode_lk
pop ecx
pop ecx
jmp short loc_836316
loc_8362ce:
jge short loc_836316
push 0
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr __lseek_lk
push dword ptr [ebp + 8]
call near ptr __get_osfhandle
add esp, 010h
push eax
call dword ptr ds:[__imp__SetEndOfFile@4]
mov esi, eax
neg esi
sbb esi, esi
neg esi
dec esi
cmp esi, ebx
jne short loc_836316
call near ptr __errno
mov dword ptr [eax], 0Dh
call near ptr ___doserrno
mov edi, eax
call dword ptr ds:[__imp__GetLastError@0]
mov dword ptr [edi], eax
loc_836316:
push 0
push dword ptr [ebp - 8]
push dword ptr [ebp + 8]
call near ptr __lseek_lk
add esp, 0Ch
mov eax, esi
pop edi
jmp short loc_83632d
loc_83632b:
mov eax, ebx
loc_83632d:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop esi
pop ebx
call near ptr sub_82aad4
leave
ret
push 0Ch
push offset unk_88dec8
call near ptr __try
mov ebx, dword ptr [ebp + 8]
cmp ebx, dword ptr ds:[unk_c9c2fc]
db 073h,06Ch ; jae 0x8363bf
mov eax, ebx
sar eax, 5
lea edi, [eax*4 + unk_c9c300]
mov eax, ebx
and eax, 01Fh
lea esi, [eax + eax*8]
shl esi, 2
mov eax, dword ptr [edi]
test byte ptr [eax + esi*1 + 4], 1
db 074h,04Ch ; je 0x8363bf
push ebx
call near ptr sub_833d6d
pop ecx
and dword ptr [ebp - 4], 0
mov eax, dword ptr [edi]
test byte ptr [eax + esi*1 + 4], 1
je short loc_836397
push dword ptr [ebp + 0Ch]
push ebx
call near ptr sub_836201
pop ecx
pop ecx
mov dword ptr [ebp - 01Ch], eax
jmp short loc_8363a6
loc_836397:
call near ptr __errno
mov dword ptr [eax], 9
or dword ptr [ebp - 01Ch], 0FFFFFFFFh
loc_8363a6:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_8363b7
mov eax, dword ptr [ebp - 01Ch]
db 0EBh,019h ; jmp 0x8363cd
mov ebx, dword ptr [ebp + 8]
.text ends
end
