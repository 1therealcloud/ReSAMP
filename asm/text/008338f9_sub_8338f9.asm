.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __chkstk:near
extern __imp__GetSystemInfo@4:byte
extern __imp__VirtualAlloc@16:byte
extern __imp__VirtualProtect@16:byte
extern __imp__VirtualQuery@12:byte
extern unk_c9ac08:byte
public sub_8338f9
public loc_833963
public loc_83398a
public loc_83398e
public loc_833992
public loc_8339a6
public loc_8339a8
public loc_8339c2
.text segment byte public use32 'CODE'
sub_8338f9:
push ebp
mov ebp, esp
sub esp, 048h
push ebx
push esi
push edi
push 4
pop eax
call near ptr __chkstk
mov ebx, esp
push 01Ch
lea eax, [ebp - 024h]
push eax
push ebx
call dword ptr ds:[__imp__VirtualQuery@12]
test eax, eax
je short loc_83398e
mov edi, dword ptr [ebp - 020h]
lea eax, [ebp - 048h]
push eax
call dword ptr ds:[__imp__GetSystemInfo@4]
mov eax, dword ptr [ebp - 044h]
lea esi, [eax - 1]
not esi
and esi, ebx
sub esi, eax
mov dword ptr [ebp - 4], eax
mov eax, dword ptr ds:[unk_c9ac08]
mov ecx, eax
dec ecx
neg ecx
sbb ecx, ecx
and ecx, 0FFFF1000h
add ecx, 011000h
add ecx, edi
cmp esi, ecx
jb short loc_83398e
cmp eax, 1
je short loc_8339a6
mov ebx, edi
mov edi, 01000h
loc_833963:
push 01Ch
lea eax, [ebp - 024h]
push eax
push ebx
call dword ptr ds:[__imp__VirtualQuery@12]
test eax, eax
je short loc_83398e
add ebx, dword ptr [ebp - 018h]
test dword ptr [ebp - 014h], edi
je short loc_833963
test byte ptr [ebp - 0Fh], 1
mov ebx, dword ptr [ebp - 024h]
je short loc_83398a
xor eax, eax
inc eax
jmp short loc_8339c2
loc_83398a:
cmp esi, ebx
jae short loc_833992
loc_83398e:
xor eax, eax
jmp short loc_8339c2
loc_833992:
push 4
push edi
push dword ptr [ebp - 4]
push ebx
call dword ptr ds:[__imp__VirtualAlloc@16]
mov eax, dword ptr ds:[unk_c9ac08]
jmp short loc_8339a8
loc_8339a6:
mov ebx, esi
loc_8339a8:
dec eax
neg eax
sbb eax, eax
and eax, 0103h
lea ecx, [ebp - 8]
push ecx
inc eax
push eax
push dword ptr [ebp - 4]
push ebx
call dword ptr ds:[__imp__VirtualProtect@16]
loc_8339c2:
lea esp, [ebp - 054h]
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
