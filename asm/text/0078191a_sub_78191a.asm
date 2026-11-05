.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetSystemInfo@4:byte
extern __imp__RegCloseKey@4:byte
extern __imp__RegOpenKeyA@12:byte
extern __imp__RegQueryValueExA@24:byte
extern aDisablemmx:byte
extern aSoftwareMicr_0:byte
extern sub_7818f5:near
extern unk_8d88bc:byte
public sub_78191a
public loc_78197f
public loc_781988
public loc_7819c2
public loc_7819c7
.text segment byte public use32 'CODE'
sub_78191a:
push ebp
mov ebp, esp
sub esp, 034h
push edi
lea eax, [ebp - 4]
push eax
push offset aSoftwareMicr_0
push 080000002h
call dword ptr ds:[__imp__RegOpenKeyA@12]
xor edi, edi
test eax, eax
jne short loc_781988
lea eax, [ebp - 8]
push eax
lea eax, [ebp - 010h]
push eax
lea eax, [ebp - 0Ch]
push eax
push edi
push offset aDisablemmx
push dword ptr [ebp - 4]
mov dword ptr [ebp - 8], 4
call dword ptr ds:[__imp__RegQueryValueExA@24]
test eax, eax
jne short loc_78197f
cmp dword ptr [ebp - 0Ch], 4
jne short loc_78197f
cmp dword ptr [ebp - 010h], edi
je short loc_78197f
push dword ptr [ebp - 4]
call dword ptr ds:[__imp__RegCloseKey@4]
mov dword ptr ds:[unk_8d88bc], edi
xor eax, eax
jmp short loc_7819c7
loc_78197f:
push dword ptr [ebp - 4]
call dword ptr ds:[__imp__RegCloseKey@4]
loc_781988:
cmp dword ptr ds:[unk_8d88bc], edi
jge short loc_7819c2
lea eax, [ebp - 034h]
push eax
mov dword ptr ds:[unk_8d88bc], edi
call dword ptr ds:[__imp__GetSystemInfo@4]
cmp word ptr [ebp - 034h], di
jne short loc_7819c2
cmp word ptr [ebp - 014h], 5
jb short loc_7819c2
call near ptr sub_7818f5
test eax, eax
je short loc_7819c2
emms
mov dword ptr ds:[unk_8d88bc], 1
loc_7819c2:
mov eax, dword ptr ds:[unk_8d88bc]
loc_7819c7:
pop edi
leave
ret
.text ends
end
