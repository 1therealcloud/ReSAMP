.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___dtold:near
extern _strcpy_0:near
extern sub_82aad4:near
extern sub_835f6d:near
extern unk_8e31bc:byte
public sub_832e1c
.text segment byte public use32 'CODE'
sub_832e1c:
push ebp
mov ebp, esp
sub esp, 02Ch
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push esi
mov dword ptr [ebp - 4], eax
push edi
lea eax, [ebp + 8]
push eax
lea eax, [ebp - 010h]
push eax
call near ptr ___dtold
pop ecx
pop ecx
lea eax, [ebp - 02Ch]
push eax
push 0
push 011h
sub esp, 0Ch
lea esi, [ebp - 010h]
mov edi, esp
movsd
movsd
movsw
call near ptr sub_835f6d
mov esi, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 014h]
mov dword ptr [esi + 8], eax
movsx eax, byte ptr [ebp - 02Ah]
mov dword ptr [esi], eax
movsx eax, word ptr [ebp - 02Ch]
mov dword ptr [esi + 4], eax
lea eax, [ebp - 028h]
push eax
push edi
call near ptr _strcpy_0
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
add esp, 020h
mov dword ptr [esi + 0Ch], edi
mov eax, esi
call near ptr sub_82aad4
pop edi
pop esi
leave
ret
.text ends
end
