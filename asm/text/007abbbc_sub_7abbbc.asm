.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _isalpha:near
extern _isdigit:near
extern aColor_0:byte
extern aInvalidRefer_0:byte
extern aInvalidReferen:byte
extern aPosition_0:byte
extern aPsize_0:byte
extern atoi:near
extern strcasecmp:near
extern strncpy:near
extern sub_7899a1:near
public sub_7abbbc
public loc_7abbf3
public loc_7abbfa
public loc_7abc0b
public loc_7abc29
public loc_7abc3d
public loc_7abc4b
public loc_7abc54
public loc_7abc5a
public loc_7abc6f
public loc_7abc79
public loc_7abc81
public loc_7abcb3
public loc_7abcbb
public loc_7abcd8
public loc_7abcdf
public loc_7abcf5
public loc_7abd18
public loc_7abd1f
public loc_7abd33
public loc_7abd46
public loc_7abd4d
public loc_7abd53
public loc_7abd5e
public loc_7abd7d
public loc_7abd7e
.text segment byte public use32 'CODE'
sub_7abbbc:
push ebp
mov ebp, esp
sub esp, 028h
mov eax, ecx
mov ecx, dword ptr [eax + 030h]
push edi
xor edi, edi
and ecx, 0FFFF0000h
cmp ecx, 046580000h
mov dword ptr [ebp - 8], eax
mov dword ptr [ebp - 4], edi
jne short loc_7abbfa
mov ecx, dword ptr [ebp + 8]
cmp dword ptr [ecx + 050h], -1
jne short loc_7abbf3
add eax, 010Ch
mov edx, dword ptr [eax]
mov dword ptr [ecx + 050h], edx
inc dword ptr [eax]
loc_7abbf3:
xor eax, eax
jmp near ptr loc_7abd7e
loc_7abbfa:
push ebx
mov ebx, dword ptr [ebp + 8]
cmp dword ptr [ebx + 050h], -1
je short loc_7abc0b
xor eax, eax
jmp near ptr loc_7abd7d
loc_7abc0b:
mov eax, dword ptr [ebx + 04Ch]
push esi
push 020h
push dword ptr [eax + 018h]
lea eax, [ebp - 028h]
push eax
call near ptr strncpy
add esp, 0Ch
cmp byte ptr [ebp - 028h], 0
lea esi, [ebp - 028h]
je short loc_7abc4b
loc_7abc29:
movsx eax, byte ptr [esi]
push eax
call near ptr _isalpha
test eax, eax
pop ecx
je short loc_7abc3d
inc esi
cmp byte ptr [esi], 0
jne short loc_7abc29
loc_7abc3d:
cmp byte ptr [esi], 0
je short loc_7abc54
push esi
call near ptr atoi
pop ecx
mov edi, eax
loc_7abc4b:
cmp byte ptr [esi], 0
je short loc_7abc54
and byte ptr [esi], 0
inc esi
loc_7abc54:
mov al, byte ptr [esi]
test al, al
je short loc_7abc79
loc_7abc5a:
movsx eax, al
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_7abc6f
inc esi
mov al, byte ptr [esi]
test al, al
jne short loc_7abc5a
loc_7abc6f:
cmp byte ptr [esi], 0
je short loc_7abc79
or edi, 0FFFFFFFFh
jmp short loc_7abc81
loc_7abc79:
mov eax, dword ptr [ebx + 054h]
shr eax, 2
add edi, eax
loc_7abc81:
mov ecx, dword ptr [ebp - 8]
mov eax, dword ptr [ebx]
mov ecx, dword ptr [ecx + 010h]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 4]
test al, 8
je short loc_7abcf5
test ah, 1
jne short loc_7abcf5
lea eax, [ebp - 028h]
push offset aPosition_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7abcbb
mov dword ptr [ebp - 4], 2
loc_7abcb3:
cmp edi, 1
sbb esi, esi
inc esi
jmp short loc_7abcdf
loc_7abcbb:
lea eax, [ebp - 028h]
push offset aPsize_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7abcd8
mov dword ptr [ebp - 4], 3
jmp short loc_7abcb3
loc_7abcd8:
and dword ptr [ebp - 4], 0
xor esi, esi
inc esi
loc_7abcdf:
test esi, esi
je short loc_7abd46
cmp dword ptr [ebx + 0Ch], 0
jne short loc_7abd46
push edi
lea eax, [ebp - 028h]
push eax
push offset aInvalidReferen
jmp short loc_7abd33
loc_7abcf5:
test al, 010h
je short loc_7abd4d
lea eax, [ebp - 028h]
push offset aColor_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7abd18
inc eax
cmp edi, eax
sbb esi, esi
mov dword ptr [ebp - 4], eax
inc esi
jmp short loc_7abd1f
loc_7abd18:
and dword ptr [ebp - 4], 0
xor esi, esi
inc esi
loc_7abd1f:
test esi, esi
je short loc_7abd46
cmp dword ptr [ebx + 0Ch], 0
jne short loc_7abd46
push edi
lea eax, [ebp - 028h]
push eax
push offset aInvalidRefer_0
loc_7abd33:
push 01196h
push dword ptr [ebx + 04Ch]
push dword ptr [ebp - 8]
call near ptr sub_7899a1
add esp, 018h
loc_7abd46:
mov eax, dword ptr [ebp - 4]
test eax, eax
jne short loc_7abd53
loc_7abd4d:
mov eax, dword ptr [ebp - 4]
xor esi, esi
inc esi
loc_7abd53:
cmp edi, 0FFFFh
jbe short loc_7abd5e
xor esi, esi
inc esi
loc_7abd5e:
or edi, 0FFFFFF00h
and eax, 0FFh
shl edi, 8
or edi, eax
mov eax, esi
neg eax
sbb eax, eax
mov dword ptr [ebx + 050h], edi
and eax, 080004005h
pop esi
loc_7abd7d:
pop ebx
loc_7abd7e:
pop edi
leave
ret 8
.text ends
end
