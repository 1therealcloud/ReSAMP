.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_77f17e:near
extern sub_77f23d:near
extern sub_77f381:near
public sub_78060a
public loc_78062d
public loc_780640
public loc_780688
public loc_780689
.text segment byte public use32 'CODE'
sub_78060a:
push ebp
mov ebp, esp
sub esp, 028h
mov ecx, dword ptr [ebp + 8]
push 0
lea eax, [ebp + 0Ch]
push eax
lea eax, [ebp - 4]
push eax
push dword ptr [ebp + 0Ch]
call near ptr sub_77f23d
test eax, eax
jge short loc_78062d
xor eax, eax
jmp short loc_780689
loc_78062d:
mov eax, dword ptr [ebp + 0Ch]
movzx ecx, word ptr [eax + 8]
push ebx
mov ebx, dword ptr [ebp + 010h]
cmp ebx, ecx
jb short loc_780640
xor eax, eax
jmp short loc_780688
loc_780640:
mov ecx, dword ptr [ebp + 8]
push esi
mov esi, dword ptr [ebp - 4]
push edi
push eax
push esi
call near ptr sub_77f17e
imul ebx, eax
push 5
pop ecx
lea edi, [ebp - 028h]
rep movsd
mov esi, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + 8]
add word ptr [ebp - 022h], bx
and dword ptr [ebp - 018h], 0
lea edi, [ebp - 014h]
movsd
movsd
mov word ptr [ebp - 020h], ax
movsd
lea eax, [ebp - 014h]
push eax
lea eax, [ebp - 028h]
movsd
push eax
mov word ptr [ebp - 0Ch], 1
call near ptr sub_77f381
pop edi
pop esi
loc_780688:
pop ebx
loc_780689:
leave
ret 0Ch
.text ends
end
