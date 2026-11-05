.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0exception@@QAE@ABV0@@Z:near
extern _eh_handler_4f4230:near
extern sub_4f3e80:near
extern unk_887d5c:byte
public sub_4f4230
.text segment byte public use32 'CODE'
sub_4f4230:
push -1
push offset _eh_handler_4f4230
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr ??0exception@@QAE@ABV0@@Z
xor eax, eax
push -1
lea ecx, [esi + 0Ch]
mov dword ptr [esi], offset unk_887d5c
push eax
add edi, 0Ch
mov dword ptr [ecx + 018h], 0Fh
mov dword ptr [ecx + 014h], eax
push edi
mov dword ptr [esp + 020h], eax
mov byte ptr [ecx + 4], al
call near ptr sub_4f3e80
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
