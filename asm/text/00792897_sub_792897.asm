.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_792897
public loc_7928a4
public loc_7928d6
public loc_7928f7
public loc_792907
public loc_79290f
public loc_792918
public loc_79293d
public loc_79293f
.text segment byte public use32 'CODE'
sub_792897:
push ebx
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esp + 010h]
mov ebx, ecx
loc_7928a4:
test edi, edi
je short loc_79290f
mov eax, dword ptr [edi + 4]
cmp eax, 1
jne short loc_7928d6
test esi, esi
je near ptr loc_79293d
cmp dword ptr [esi + 4], eax
jne short loc_7928d6
push dword ptr [esi + 8]
mov ecx, ebx
push dword ptr [edi + 8]
call near ptr sub_792897
test eax, eax
je short loc_79293d
mov edi, dword ptr [edi + 0Ch]
mov esi, dword ptr [esi + 0Ch]
jmp short loc_7928a4
loc_7928d6:
test esi, esi
je short loc_79293d
cmp eax, dword ptr [esi + 4]
jne short loc_79293d
sub eax, 5
je short loc_792907
dec eax
dec eax
je short loc_7928f7
dec eax
je short loc_792918
dec eax
dec eax
jne short loc_79293d
mov esi, dword ptr [esi + 020h]
mov edi, dword ptr [edi + 020h]
jmp short loc_7928a4
loc_7928f7:
mov eax, dword ptr [edi + 014h]
cmp eax, dword ptr [esi + 014h]
jne short loc_79293d
mov esi, dword ptr [esi + 010h]
mov edi, dword ptr [edi + 010h]
jmp short loc_7928a4
loc_792907:
mov esi, dword ptr [esi + 018h]
mov edi, dword ptr [edi + 018h]
jmp short loc_7928a4
loc_79290f:
xor eax, eax
test esi, esi
sete al
jmp short loc_79293f
loc_792918:
mov eax, dword ptr [edi + 010h]
cmp eax, dword ptr [esi + 010h]
jne short loc_79293d
mov eax, dword ptr [edi + 014h]
cmp eax, dword ptr [esi + 014h]
jne short loc_79293d
mov eax, dword ptr [edi + 018h]
cmp eax, dword ptr [esi + 018h]
jne short loc_79293d
mov eax, dword ptr [edi + 01Ch]
cmp eax, dword ptr [esi + 01Ch]
jne short loc_79293d
xor eax, eax
inc eax
jmp short loc_79293f
loc_79293d:
xor eax, eax
loc_79293f:
pop edi
pop esi
pop ebx
ret 8
.text ends
end
