.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _fread:near
public sub_5c89b0
public loc_5c89ec
public loc_5c8a12
.text segment byte public use32 'CODE'
sub_5c89b0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, dword ptr [edi + 018h]
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr [esi + 020h]
push eax
push 01000h
push 1
push ecx
call near ptr _fread
add esp, 010h
test eax, eax
ja short loc_5c8a12
mov al, byte ptr [esi + 024h]
test al, al
je short loc_5c89ec
mov edx, dword ptr [edi]
mov dword ptr [edx + 014h], 02Ah
mov eax, dword ptr [edi]
push edi
call dword ptr [eax]
add esp, 4
loc_5c89ec:
mov ecx, dword ptr [edi]
mov dword ptr [ecx + 014h], 078h
mov edx, dword ptr [edi]
push -1
push edi
call dword ptr [edx + 4]
mov eax, dword ptr [esi + 020h]
mov byte ptr [eax], 0FFh
mov ecx, dword ptr [esi + 020h]
add esp, 8
mov byte ptr [ecx + 1], 0D9h
mov eax, 2
loc_5c8a12:
mov edx, dword ptr [esi + 020h]
mov dword ptr [esi + 4], eax
pop edi
mov dword ptr [esi], edx
mov byte ptr [esi + 024h], 0
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
