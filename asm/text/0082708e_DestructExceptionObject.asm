.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?terminate@@YAXXZ:near
extern __SEH_epilog:near
extern __try:near
extern sub_821539:near
extern unk_8882f8:byte
public ___DestructExceptionObject
public loc_8270bc
.text segment byte public use32 'CODE'
___DestructExceptionObject:
push 8
push offset unk_8882f8
call near ptr __try
mov eax, dword ptr [ebp + 8]
test eax, eax
je short loc_8270bc
mov ecx, dword ptr [eax + 01Ch]
mov ecx, dword ptr [ecx + 4]
test ecx, ecx
je short loc_8270bc
and dword ptr [ebp - 4], 0
push ecx
push dword ptr [eax + 018h]
call near ptr sub_821539
or dword ptr [ebp - 4], 0FFFFFFFFh
loc_8270bc:
call near ptr __SEH_epilog
ret
xor eax, eax
cmp byte ptr [ebp + 0Ch], al
setne al
ret
mov esp, dword ptr [ebp - 018h]
jmp near ptr ?terminate@@YAXXZ
.text ends
end
