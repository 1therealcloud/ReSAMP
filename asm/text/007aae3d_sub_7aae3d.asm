.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXGetTargetDescByName@12:near
extern _isdigit:near
extern _tolower:near
extern aConstantVariab:byte
extern atoi:near
extern sub_7899a1:near
public sub_7aae3d
public loc_7aae5e
public loc_7aae6e
public loc_7aae81
public loc_7aae8c
public loc_7aae8f
public loc_7aaec1
public loc_7aaed8
public loc_7aaeea
public loc_7aaef9
public loc_7aaf07
public loc_7aaf2e
public loc_7aaf2f
public loc_7aaf6c
public loc_7aaf79
public loc_7aaf7b
public loc_7aaf7d
.text segment byte public use32 'CODE'
sub_7aae3d:
push ebp
mov ebp, esp
sub esp, 018h
push edi
xor edi, edi
and dword ptr [ebp - 4], edi
and dword ptr [ebp - 8], edi
cmp dword ptr [ecx + 0ECh], edi
mov dword ptr [ebp - 0Ch], ecx
jne short loc_7aae5e
xor eax, eax
jmp near ptr loc_7aaf7d
loc_7aae5e:
mov eax, dword ptr [ebp + 8]
push ebx
mov ebx, dword ptr [eax + 030h]
test ebx, ebx
push esi
je near ptr loc_7aaef9
loc_7aae6e:
mov eax, dword ptr [ebx + 8]
cmp dword ptr [eax + 4], 010h
jne short loc_7aaeea
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
je short loc_7aae81
mov ecx, dword ptr [ecx + 018h]
loc_7aae81:
mov eax, dword ptr [eax + 014h]
test eax, eax
jne short loc_7aae8c
xor esi, esi
jmp short loc_7aae8f
loc_7aae8c:
mov esi, dword ptr [eax + 018h]
loc_7aae8f:
test ecx, ecx
je short loc_7aaed8
lea eax, [ebp - 018h]
push eax
push 0
push ecx
call near ptr _D3DXGetTargetDescByName@12
test eax, eax
jl short loc_7aaeea
movsx eax, byte ptr [esi]
push eax
call near ptr _tolower
cmp eax, 063h
pop ecx
jne short loc_7aaeea
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax + 030h]
cmp eax, dword ptr [ebp - 014h]
jne short loc_7aaec1
mov edi, esi
jmp short loc_7aaeea
loc_7aaec1:
xor eax, dword ptr [ebp - 014h]
test eax, 0FFFF0000h
jne short loc_7aaeea
test word ptr [ebp - 014h], 0FFFFh
jne short loc_7aaeea
mov dword ptr [ebp - 4], esi
jmp short loc_7aaeea
loc_7aaed8:
movsx eax, byte ptr [esi]
push eax
call near ptr _tolower
cmp eax, 063h
pop ecx
jne short loc_7aaeea
mov dword ptr [ebp - 8], esi
loc_7aaeea:
mov ebx, dword ptr [ebx + 0Ch]
test ebx, ebx
jne near ptr loc_7aae6e
test edi, edi
jne short loc_7aaf07
loc_7aaef9:
mov edi, dword ptr [ebp - 4]
test edi, edi
jne short loc_7aaf07
mov edi, dword ptr [ebp - 8]
test edi, edi
je short loc_7aaf79
loc_7aaf07:
movsx eax, byte ptr [edi]
push eax
call near ptr _tolower
cmp eax, 063h
pop ecx
jne short loc_7aaf79
lea ebx, [edi + 1]
movsx eax, byte ptr [ebx]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_7aaf79
add edi, 2
mov esi, edi
jmp short loc_7aaf2f
loc_7aaf2e:
inc esi
loc_7aaf2f:
movsx eax, byte ptr [esi]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
jne short loc_7aaf2e
cmp byte ptr [esi], al
jne short loc_7aaf79
push ebx
call near ptr atoi
cmp eax, 01FFFh
pop ecx
jbe short loc_7aaf6c
push eax
push edi
push offset aConstantVariab
push 0
push 0
push dword ptr [ebp - 0Ch]
call near ptr sub_7899a1
add esp, 018h
mov eax, 080004005h
jmp short loc_7aaf7b
loc_7aaf6c:
mov ecx, dword ptr [ebp + 0Ch]
shl eax, 2
or eax, 2
or word ptr [ecx + 0Ah], ax
loc_7aaf79:
xor eax, eax
loc_7aaf7b:
pop esi
pop ebx
loc_7aaf7d:
pop edi
leave
ret 8
.text ends
end
