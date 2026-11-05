.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __dosmaperr:near
extern __errno:near
extern __get_osfhandle:near
extern __imp__GetLastError@0:byte
extern __imp__SetFilePointer@16:byte
extern unk_c9c300:byte
public __lseeki64_lk
public loc_8343ba
public loc_8343e3
public loc_8343e9
public loc_834408
.text segment byte public use32 'CODE'
__lseeki64_lk:
push ebp
mov ebp, esp
push ecx
push ecx
mov eax, dword ptr [ebp + 0Ch]
push esi
mov esi, dword ptr [ebp + 8]
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp + 010h]
push edi
push esi
mov dword ptr [ebp - 4], eax
call near ptr __get_osfhandle
or edi, 0FFFFFFFFh
cmp eax, edi
pop ecx
jne short loc_8343ba
call near ptr __errno
mov dword ptr [eax], 9
jmp short loc_8343e3
loc_8343ba:
push dword ptr [ebp + 014h]
lea ecx, [ebp - 4]
push ecx
push dword ptr [ebp - 8]
push eax
call dword ptr ds:[__imp__SetFilePointer@16]
cmp eax, edi
mov dword ptr [ebp - 8], eax
jne short loc_8343e9
call dword ptr ds:[__imp__GetLastError@0]
test eax, eax
je short loc_8343e9
push eax
call near ptr __dosmaperr
pop ecx
loc_8343e3:
mov eax, edi
mov edx, edi
jmp short loc_834408
loc_8343e9:
mov eax, esi
sar eax, 5
mov eax, dword ptr [eax*4 + unk_c9c300]
and esi, 01Fh
lea ecx, [esi + esi*8]
lea eax, [eax + ecx*4 + 4]
and byte ptr [eax], 0FDh
mov eax, dword ptr [ebp - 8]
mov edx, dword ptr [ebp - 4]
loc_834408:
pop edi
pop esi
leave
ret
.text ends
end
