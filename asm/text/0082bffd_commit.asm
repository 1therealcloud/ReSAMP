.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___doserrno:near
extern __errno:near
extern __get_osfhandle:near
extern __imp__FlushFileBuffers@4:byte
extern __imp__GetLastError@0:byte
extern __try:near
extern sub_82c09d:near
extern sub_82c0a5:near
extern sub_833d6d:near
extern unk_88bec8:byte
extern unk_c9c2fc:byte
extern unk_c9c300:byte
public __commit
public loc_82c069
public loc_82c06d
public loc_82c07d
public loc_82c08c
.text segment byte public use32 'CODE'
__commit:
push 0Ch
push offset unk_88bec8
call near ptr __try
mov ebx, dword ptr [ebp + 8]
cmp ebx, dword ptr ds:[unk_c9c2fc]
jae near ptr sub_82c0a5
mov eax, ebx
sar eax, 5
lea edi, [eax*4 + unk_c9c300]
mov eax, ebx
and eax, 01Fh
lea esi, [eax + eax*8]
shl esi, 2
mov eax, dword ptr [edi]
test byte ptr [eax + esi*1 + 4], 1
db 074h,06Dh ; je 0x82c0a5
push ebx
call near ptr sub_833d6d
pop ecx
and dword ptr [ebp - 4], 0
mov eax, dword ptr [edi]
test byte ptr [eax + esi*1 + 4], 1
je short loc_82c07d
push ebx
call near ptr __get_osfhandle
pop ecx
push eax
call dword ptr ds:[__imp__FlushFileBuffers@4]
test eax, eax
jne short loc_82c069
call dword ptr ds:[__imp__GetLastError@0]
mov dword ptr [ebp - 01Ch], eax
jmp short loc_82c06d
loc_82c069:
and dword ptr [ebp - 01Ch], 0
loc_82c06d:
cmp dword ptr [ebp - 01Ch], 0
je short loc_82c08c
call near ptr ___doserrno
mov ecx, dword ptr [ebp - 01Ch]
mov dword ptr [eax], ecx
loc_82c07d:
call near ptr __errno
mov dword ptr [eax], 9
or dword ptr [ebp - 01Ch], 0FFFFFFFFh
loc_82c08c:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_82c09d
mov eax, dword ptr [ebp - 01Ch]
db 0EBh,019h ; jmp 0x82c0b3
mov ebx, dword ptr [ebp + 8]
.text ends
end
