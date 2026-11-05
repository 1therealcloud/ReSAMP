.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErrorU:byte
extern sub_79227b:near
extern sub_79280e:near
public sub_792c08
public loc_792c1b
public loc_792c36
public loc_792c51
public loc_792c56
public loc_792c69
public loc_792c6e
public loc_792c74
public loc_792c79
public loc_792c7f
public loc_792c91
public loc_792cae
public loc_792cb1
public loc_792ccc
.text segment byte public use32 'CODE'
sub_792c08:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
xor edx, edx
cmp esi, edx
push edi
mov ebx, ecx
je short loc_792c74
mov edi, dword ptr [esp + 014h]
loc_792c1b:
mov eax, dword ptr [esi + 4]
dec eax
je short loc_792c56
sub eax, 4
je short loc_792c51
dec eax
dec eax
je short loc_792c36
dec eax
je short loc_792c91
dec eax
dec eax
jne short loc_792c7f
mov esi, dword ptr [esi + 020h]
jmp short loc_792c6e
loc_792c36:
mov esi, dword ptr [esi + 010h]
push esi
mov ecx, ebx
call near ptr sub_79280e
mov ecx, eax
test ecx, ecx
je short loc_792c74
mov eax, edi
xor edx, edx
div ecx
mov edi, edx
jmp short loc_792c6e
loc_792c51:
mov esi, dword ptr [esi + 018h]
jmp short loc_792c6e
loc_792c56:
push dword ptr [esi + 8]
mov ecx, ebx
call near ptr sub_79280e
cmp edi, eax
jae short loc_792c69
mov esi, dword ptr [esi + 8]
jmp short loc_792c6e
loc_792c69:
mov esi, dword ptr [esi + 0Ch]
sub edi, eax
loc_792c6e:
xor edx, edx
cmp esi, edx
jne short loc_792c1b
loc_792c74:
mov eax, 080004005h
loc_792c79:
pop edi
pop esi
pop ebx
ret 0Ch
loc_792c7f:
push offset aInternalErrorU
push edx
push edx
push ebx
call near ptr sub_79227b
add esp, 010h
jmp short loc_792ccc
loc_792c91:
mov ecx, dword ptr [esi + 010h]
sub ecx, edx
mov eax, dword ptr [esp + 018h]
je short loc_792cae
dec ecx
je short loc_792cae
dec ecx
je short loc_792cae
dec ecx
jne short loc_792cb1
mov dword ptr [eax + 010h], 3
jmp short loc_792cb1
loc_792cae:
mov dword ptr [eax + 010h], edx
loc_792cb1:
mov ecx, dword ptr [esi + 014h]
mov dword ptr [eax + 014h], ecx
xor ecx, ecx
inc ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], ecx
mov ecx, dword ptr [esi + 020h]
and ecx, 0200h
mov dword ptr [eax + 020h], ecx
loc_792ccc:
xor eax, eax
jmp short loc_792c79
.text ends
end
