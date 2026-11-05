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
public __lseek_lk
public loc_82b933
public loc_82b954
public loc_82b956
public loc_82b966
public loc_82b983
.text segment byte public use32 'CODE'
__lseek_lk:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr __get_osfhandle
cmp eax, -1
pop ecx
jne short loc_82b933
call near ptr __errno
mov dword ptr [eax], 9
or eax, 0FFFFFFFFh
pop esi
ret
loc_82b933:
push edi
push dword ptr [esp + 014h]
push 0
push dword ptr [esp + 018h]
push eax
call dword ptr ds:[__imp__SetFilePointer@16]
mov edi, eax
cmp edi, -1
jne short loc_82b954
call dword ptr ds:[__imp__GetLastError@0]
jmp short loc_82b956
loc_82b954:
xor eax, eax
loc_82b956:
test eax, eax
je short loc_82b966
push eax
call near ptr __dosmaperr
pop ecx
or eax, 0FFFFFFFFh
jmp short loc_82b983
loc_82b966:
mov ecx, esi
and esi, 01Fh
sar ecx, 5
mov ecx, dword ptr [ecx*4 + unk_c9c300]
mov eax, esi
lea eax, [eax + eax*8]
lea eax, [ecx + eax*4 + 4]
and byte ptr [eax], 0FDh
mov eax, edi
loc_82b983:
pop edi
pop esi
ret
.text ends
end
