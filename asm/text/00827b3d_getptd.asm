.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __XcptActTab:byte
extern ___flsindex:byte
extern ___freetlocinfo:near
extern __amsg_exit:near
extern __imp__GetCurrentThreadId@0:byte
extern __imp__GetLastError@0:byte
extern __imp__SetLastError@4:byte
extern __imp__TlsGetValue@4:byte
extern __imp__TlsSetValue@8:byte
extern __lock:near
extern __try:near
extern __unlockexit_2:near
extern _calloc:near
extern _free:near
extern sub_827d10:near
extern unk_888370:byte
extern unk_8e2ec0:byte
extern unk_8e2f14:byte
extern unk_c9c084:byte
public __getptd
public loc_827b9a
public loc_827ba2
public loc_827be3
public loc_827bf1
public loc_827bff
public loc_827c0d
public loc_827c1b
public loc_827c29
public loc_827c37
public loc_827c48
public loc_827c71
public loc_827c9e
public loc_827ca7
public loc_827cb0
public loc_827cb9
public loc_827cdd
public loc_827ced
public loc_827cfb
.text segment byte public use32 'CODE'
__getptd:
push ebx
push esi
call dword ptr ds:[__imp__GetLastError@0]
push dword ptr ds:[___flsindex]
mov ebx, eax
call dword ptr ds:[__imp__TlsGetValue@4]
mov esi, eax
test esi, esi
jne short loc_827ba2
push 088h
push 1
call near ptr _calloc
mov esi, eax
test esi, esi
pop ecx
pop ecx
je short loc_827b9a
push esi
push dword ptr ds:[___flsindex]
call dword ptr ds:[__imp__TlsSetValue@8]
test eax, eax
je short loc_827b9a
mov dword ptr [esi + 054h], offset __XcptActTab
mov dword ptr [esi + 014h], 1
call dword ptr ds:[__imp__GetCurrentThreadId@0]
or dword ptr [esi + 4], 0FFFFFFFFh
mov dword ptr [esi], eax
jmp short loc_827ba2
loc_827b9a:
push 010h
call near ptr __amsg_exit
pop ecx
loc_827ba2:
push ebx
call dword ptr ds:[__imp__SetLastError@4]
mov eax, esi
pop esi
pop ebx
ret
push 010h
push offset unk_888370
call near ptr __try
mov eax, dword ptr ds:[___flsindex]
cmp eax, -1
je near ptr loc_827cfb
mov esi, dword ptr [ebp + 8]
test esi, esi
jne short loc_827be3
push eax
call dword ptr ds:[__imp__TlsGetValue@4]
mov esi, eax
mov dword ptr [ebp + 8], esi
test esi, esi
je near ptr loc_827ced
loc_827be3:
mov eax, dword ptr [esi + 024h]
test eax, eax
je short loc_827bf1
push eax
call near ptr _free
pop ecx
loc_827bf1:
mov eax, dword ptr [esi + 02Ch]
test eax, eax
je short loc_827bff
push eax
call near ptr _free
pop ecx
loc_827bff:
mov eax, dword ptr [esi + 034h]
test eax, eax
je short loc_827c0d
push eax
call near ptr _free
pop ecx
loc_827c0d:
mov eax, dword ptr [esi + 03Ch]
test eax, eax
je short loc_827c1b
push eax
call near ptr _free
pop ecx
loc_827c1b:
mov eax, dword ptr [esi + 044h]
test eax, eax
je short loc_827c29
push eax
call near ptr _free
pop ecx
loc_827c29:
mov eax, dword ptr [esi + 048h]
test eax, eax
je short loc_827c37
push eax
call near ptr _free
pop ecx
loc_827c37:
mov eax, dword ptr [esi + 054h]
cmp eax, offset __XcptActTab
je short loc_827c48
push eax
call near ptr _free
pop ecx
loc_827c48:
push 0Dh
call near ptr __lock
pop ecx
and dword ptr [ebp - 4], 0
mov eax, dword ptr [esi + 060h]
mov dword ptr [ebp - 01Ch], eax
test eax, eax
je short loc_827c71
dec dword ptr [eax]
jne short loc_827c71
cmp eax, dword ptr ds:[unk_c9c084]
je short loc_827c71
push eax
call near ptr _free
pop ecx
loc_827c71:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr __unlockexit_2
push 0Ch
call near ptr __lock
pop ecx
mov dword ptr [ebp - 4], 1
mov eax, dword ptr [esi + 064h]
mov dword ptr [ebp - 020h], eax
test eax, eax
je short loc_827cdd
dec dword ptr [eax]
mov ecx, dword ptr [eax + 02Ch]
test ecx, ecx
je short loc_827c9e
dec dword ptr [ecx]
loc_827c9e:
mov ecx, dword ptr [eax + 034h]
test ecx, ecx
je short loc_827ca7
dec dword ptr [ecx]
loc_827ca7:
mov ecx, dword ptr [eax + 030h]
test ecx, ecx
je short loc_827cb0
dec dword ptr [ecx]
loc_827cb0:
mov ecx, dword ptr [eax + 040h]
test ecx, ecx
je short loc_827cb9
dec dword ptr [ecx]
loc_827cb9:
mov ecx, dword ptr [eax + 04Ch]
dec dword ptr [ecx + 0B4h]
cmp eax, dword ptr ds:[unk_8e2f14]
je short loc_827cdd
cmp eax, offset unk_8e2ec0
je short loc_827cdd
cmp dword ptr [eax], 0
jne short loc_827cdd
push eax
call near ptr ___freetlocinfo
pop ecx
loc_827cdd:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_827d10
push esi
call near ptr _free
pop ecx
loc_827ced:
push 0
push dword ptr ds:[___flsindex]
call dword ptr ds:[__imp__TlsSetValue@8]
loc_827cfb:
call near ptr __SEH_epilog
ret
mov esi, dword ptr [ebp + 8]
.text ends
end
