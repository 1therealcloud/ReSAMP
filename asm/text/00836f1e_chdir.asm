.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __dosmaperr:near
extern __imp__GetCurrentDirectoryA@8:byte
extern __imp__GetLastError@0:byte
extern __imp__SetCurrentDirectoryA@4:byte
extern __imp__SetEnvironmentVariableA@8:byte
extern __mbctoupper:near
extern sub_82aad4:near
extern unk_8e31bc:byte
public __chdir
public loc_836f63
public loc_836f6b
public loc_836f99
public loc_836f9d
public loc_836fad
.text segment byte public use32 'CODE'
__chdir:
push ebp
mov ebp, esp
sub esp, 0110h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push dword ptr [ebp + 8]
mov dword ptr [ebp - 4], eax
call dword ptr ds:[__imp__SetCurrentDirectoryA@4]
test eax, eax
je short loc_836f9d
lea eax, [ebp - 0110h]
push eax
push 0105h
call dword ptr ds:[__imp__GetCurrentDirectoryA@8]
test eax, eax
je short loc_836f9d
mov al, byte ptr [ebp - 0110h]
cmp al, 05Ch
je short loc_836f63
cmp al, 02Fh
jne short loc_836f6b
loc_836f63:
cmp al, byte ptr [ebp - 010Fh]
je short loc_836f99
loc_836f6b:
movzx eax, al
push eax
mov byte ptr [ebp - 8], 03Dh
call near ptr __mbctoupper
and byte ptr [ebp - 5], 0
mov byte ptr [ebp - 7], al
pop ecx
lea eax, [ebp - 0110h]
push eax
lea eax, [ebp - 8]
push eax
mov byte ptr [ebp - 6], 03Ah
call dword ptr ds:[__imp__SetEnvironmentVariableA@8]
test eax, eax
je short loc_836f9d
loc_836f99:
xor eax, eax
jmp short loc_836fad
loc_836f9d:
call dword ptr ds:[__imp__GetLastError@0]
push eax
call near ptr __dosmaperr
pop ecx
or eax, 0FFFFFFFFh
loc_836fad:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
call near ptr sub_82aad4
leave
ret
.text ends
end
