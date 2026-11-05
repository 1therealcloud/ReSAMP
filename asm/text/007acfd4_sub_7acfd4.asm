.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gta_empty_string:byte
public sub_7acfd4
public loc_7ad003
public loc_7ad00c
public loc_7ad02a
public loc_7ad02e
public loc_7ad033
public loc_7ad037
public loc_7ad03c
public loc_7ad03e
public loc_7ad043
public loc_7ad055
public loc_7ad073
public loc_7ad077
public loc_7ad07c
public loc_7ad0a8
.text segment byte public use32 'CODE'
sub_7acfd4:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 010h]
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [ebp + 8]
push ebx
mov ebx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + ecx*4]
push esi
push edi
mov edi, dword ptr [ebx + 044h]
mov ecx, dword ptr [edi + 020h]
test ecx, ecx
mov dword ptr [ebp + 010h], eax
mov eax, dword ptr [eax + 044h]
mov esi, offset gta_empty_string
jne short loc_7ad003
mov ecx, esi
loc_7ad003:
mov edx, dword ptr [eax + 020h]
test edx, edx
je short loc_7ad00c
mov esi, edx
loc_7ad00c:
mov al, byte ptr [ecx]
mov dl, al
cmp al, byte ptr [esi]
jne short loc_7ad02e
test dl, dl
je short loc_7ad02a
mov al, byte ptr [ecx + 1]
mov dl, al
cmp al, byte ptr [esi + 1]
jne short loc_7ad02e
inc ecx
inc ecx
inc esi
inc esi
test dl, dl
jne short loc_7ad00c
loc_7ad02a:
xor ecx, ecx
jmp short loc_7ad033
loc_7ad02e:
sbb ecx, ecx
sbb ecx, -1
loc_7ad033:
test ecx, ecx
jle short loc_7ad03c
loc_7ad037:
xor eax, eax
inc eax
jmp short loc_7ad0a8
loc_7ad03c:
jge short loc_7ad043
loc_7ad03e:
or eax, 0FFFFFFFFh
jmp short loc_7ad0a8
loc_7ad043:
mov eax, dword ptr [ebp + 010h]
mov eax, dword ptr [eax + 044h]
mov eax, dword ptr [eax + 014h]
mov esi, dword ptr [eax + 018h]
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [eax + 018h]
loc_7ad055:
mov al, byte ptr [ecx]
mov dl, al
cmp al, byte ptr [esi]
jne short loc_7ad077
test dl, dl
je short loc_7ad073
mov al, byte ptr [ecx + 1]
mov dl, al
cmp al, byte ptr [esi + 1]
jne short loc_7ad077
inc ecx
inc ecx
inc esi
inc esi
test dl, dl
jne short loc_7ad055
loc_7ad073:
xor ecx, ecx
jmp short loc_7ad07c
loc_7ad077:
sbb ecx, ecx
sbb ecx, -1
loc_7ad07c:
test ecx, ecx
jg short loc_7ad037
jl short loc_7ad03e
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [eax + 044h]
cmp edi, ecx
ja short loc_7ad037
jb short loc_7ad03e
mov ecx, dword ptr [ebx + 058h]
mov edx, dword ptr [eax + 058h]
cmp ecx, edx
jb short loc_7ad03e
ja short loc_7ad037
mov ecx, dword ptr [ebx + 0Ch]
mov edx, dword ptr [eax + 0Ch]
cmp edx, ecx
ja short loc_7ad03e
sbb eax, eax
neg eax
loc_7ad0a8:
pop edi
pop esi
pop ebx
pop ebp
ret 0Ch
.text ends
end
