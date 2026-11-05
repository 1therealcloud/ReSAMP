.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___doserrno:near
extern __errno:near
extern __read_lk:near
extern __try:near
extern sub_82b69e:near
extern sub_833d6d:near
extern unk_88be50:byte
extern unk_c9c2fc:byte
extern unk_c9c300:byte
public __read
public loc_82b676
public loc_82b68d
.text segment byte public use32 'CODE'
__read:
push 0Ch
push offset unk_88be50
call near ptr __try
mov ebx, dword ptr [ebp + 8]
cmp ebx, dword ptr ds:[unk_c9c2fc]
db 073h,078h ; jae 0x82b6a6
mov eax, ebx
sar eax, 5
lea edi, [eax*4 + unk_c9c300]
mov eax, ebx
and eax, 01Fh
lea esi, [eax + eax*8]
shl esi, 2
mov eax, dword ptr [edi]
test byte ptr [eax + esi*1 + 4], 1
db 074h,058h ; je 0x82b6a6
push ebx
call near ptr sub_833d6d
pop ecx
and dword ptr [ebp - 4], 0
mov eax, dword ptr [edi]
test byte ptr [eax + esi*1 + 4], 1
je short loc_82b676
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push ebx
call near ptr __read_lk
add esp, 0Ch
mov dword ptr [ebp - 01Ch], eax
jmp short loc_82b68d
loc_82b676:
call near ptr __errno
mov dword ptr [eax], 9
call near ptr ___doserrno
and dword ptr [eax], 0
or dword ptr [ebp - 01Ch], 0FFFFFFFFh
loc_82b68d:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_82b69e
mov eax, dword ptr [ebp - 01Ch]
db 0EBh,021h ; jmp 0x82b6bc
.text ends
end
