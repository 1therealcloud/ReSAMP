.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __dosmaperr:near
extern __free_osfhnd:near
extern __get_osfhandle:near
extern __imp__CloseHandle@4:byte
extern __imp__GetLastError@0:byte
extern unk_c9c300:byte
public __close_lk
public loc_82ae0b
public loc_82ae21
public loc_82ae3d
public loc_82ae3f
public loc_82ae6d
public loc_82ae6f
.text segment byte public use32 'CODE'
__close_lk:
push esi
mov esi, dword ptr [esp + 8]
push edi
push esi
call near ptr __get_osfhandle
cmp eax, -1
pop ecx
je short loc_82ae3d
cmp esi, 1
je short loc_82ae0b
cmp esi, 2
jne short loc_82ae21
loc_82ae0b:
push 2
call near ptr __get_osfhandle
push 1
mov edi, eax
call near ptr __get_osfhandle
cmp eax, edi
pop ecx
pop ecx
je short loc_82ae3d
loc_82ae21:
push esi
call near ptr __get_osfhandle
pop ecx
push eax
call dword ptr ds:[__imp__CloseHandle@4]
test eax, eax
jne short loc_82ae3d
call dword ptr ds:[__imp__GetLastError@0]
mov edi, eax
jmp short loc_82ae3f
loc_82ae3d:
xor edi, edi
loc_82ae3f:
push esi
call near ptr __free_osfhnd
mov eax, esi
sar eax, 5
mov eax, dword ptr [eax*4 + unk_c9c300]
and esi, 01Fh
pop ecx
lea ecx, [esi + esi*8]
and byte ptr [eax + ecx*4 + 4], 0
test edi, edi
je short loc_82ae6d
push edi
call near ptr __dosmaperr
pop ecx
or eax, 0FFFFFFFFh
jmp short loc_82ae6f
loc_82ae6d:
xor eax, eax
loc_82ae6f:
pop edi
pop esi
ret
.text ends
end
