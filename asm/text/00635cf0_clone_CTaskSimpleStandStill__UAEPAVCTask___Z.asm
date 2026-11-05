.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleStandStill@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern _eh_handler_635cf0:near
public ?clone@CTaskSimpleStandStill@@UAEPAVCTask@@@Z
public loc_635d84
.text segment byte public use32 'CODE'
?clone@CTaskSimpleStandStill@@UAEPAVCTask@@@Z:
push -1
push offset _eh_handler_635cf0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push ebx
push esi
push edi
push 020h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
xor ebx, ebx
cmp esi, ebx
mov dword ptr [esp + 024h], ebx
je short loc_635d84
mov cl, byte ptr [edi + 019h]
mov eax, dword ptr [edi + 01Ch]
mov dl, byte ptr [edi + 018h]
mov edi, dword ptr [edi + 8]
mov byte ptr [esp + 010h], cl
mov ecx, esi
mov dword ptr [esp + 014h], eax
mov byte ptr [esp + 0Ch], dl
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esp + 0Ch]
mov cl, byte ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 8], edi
mov dword ptr [esi], offset ??_7CTaskSimpleStandStill@@6B@
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], ebx
mov byte ptr [esi + 014h], bl
mov byte ptr [esi + 015h], bl
mov byte ptr [esi + 018h], al
pop edi
mov byte ptr [esi + 019h], cl
mov dword ptr [esi + 01Ch], edx
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret
loc_635d84:
mov ecx, dword ptr [esp + 01Ch]
pop edi
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
