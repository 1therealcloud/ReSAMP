.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetDriveTypeA@4:byte
public __validdrive
public loc_836d9a
public loc_836d9f
.text segment byte public use32 'CODE'
__validdrive:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 8]
test eax, eax
je short loc_836d9a
and byte ptr [ebp + 0Bh], 0
add al, 040h
mov byte ptr [ebp + 8], al
lea eax, [ebp + 8]
push eax
mov byte ptr [ebp + 9], 03Ah
mov byte ptr [ebp + 0Ah], 05Ch
call dword ptr ds:[__imp__GetDriveTypeA@4]
test eax, eax
je short loc_836d9f
cmp eax, 1
je short loc_836d9f
loc_836d9a:
xor eax, eax
inc eax
pop ebp
ret
loc_836d9f:
xor eax, eax
pop ebp
ret
.text ends
end
