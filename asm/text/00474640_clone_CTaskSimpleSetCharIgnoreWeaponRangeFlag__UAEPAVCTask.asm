.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleSetCharIgnoreWeaponRangeFlag@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern _eh_handler_474640:near
public ?clone@CTaskSimpleSetCharIgnoreWeaponRangeFlag@@UAEPAVCTask@@@Z
public loc_47468b
.text segment byte public use32 'CODE'
?clone@CTaskSimpleSetCharIgnoreWeaponRangeFlag@@UAEPAVCTask@@@Z:
push -1
push offset _eh_handler_474640
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 0Ch
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_47468b
push ebx
mov bl, byte ptr [edi + 8]
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov byte ptr [esi + 8], bl
mov dword ptr [esi], offset ??_7CTaskSimpleSetCharIgnoreWeaponRangeFlag@@6B@
mov eax, esi
pop ebx
loc_47468b:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
