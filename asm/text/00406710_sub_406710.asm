.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CloseHandle@4:byte
extern __imp__SetLastError@4:byte
extern _openStreamCount:byte
extern _streamHandles:byte
public _sub_406710
public loc_406730
public loc_406742
public loc_40674e
.text segment byte public use32 'CODE'
_sub_406710:
mov eax, dword ptr ds:[_openStreamCount]
push esi
xor esi, esi
test eax, eax
jle short loc_40674e
push ebx
mov ebx, dword ptr ds:[__imp__CloseHandle@4]
push edi
mov edi, dword ptr ds:[__imp__SetLastError@4]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_406730:
push 0
call edi
mov eax, dword ptr [esi*4 + _streamHandles]
test eax, eax
je short loc_406742
push eax
call ebx
loc_406742:
mov eax, dword ptr ds:[_openStreamCount]
inc esi
cmp esi, eax
jl short loc_406730
pop edi
pop ebx
loc_40674e:
pop esi
ret
.text ends
end
