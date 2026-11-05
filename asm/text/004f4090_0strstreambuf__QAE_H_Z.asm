.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _eh_handler_4f4090:near
extern sub_4f3e80:near
extern sub_822d97:near
extern unk_887d5c:byte
public ??0strstreambuf@@QAE@H@Z
.text segment byte public use32 'CODE'
??0strstreambuf@@QAE@H@Z:
push -1
push offset _eh_handler_4f4090
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr sub_822d97
xor eax, eax
lea ecx, [esi + 0Ch]
mov dword ptr [esi], offset unk_887d5c
push -1
mov dword ptr [ecx + 014h], eax
mov dword ptr [ecx + 018h], 0Fh
push eax
mov dword ptr [esp + 018h], eax
mov byte ptr [ecx + 4], al
mov eax, dword ptr [esp + 020h]
push eax
call near ptr sub_4f3e80
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h
.text ends
end
