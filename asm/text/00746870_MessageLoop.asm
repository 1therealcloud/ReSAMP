.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__DispatchMessageA@4:byte
extern __imp__PeekMessageA@20:byte
extern __imp__TranslateMessage@4:byte
extern unk_c17050:byte
public _MessageLoop
public loc_7468a0
public loc_7468b3
public loc_7468c1
public loc_7468d6
.text segment byte public use32 'CODE'
_MessageLoop:
sub esp, 01Ch
push esi
mov esi, dword ptr ds:[__imp__PeekMessageA@20]
push 3
push 0
push 0
push 0
lea eax, [esp + 014h]
push eax
call esi
test eax, eax
je short loc_7468d6
push ebx
mov ebx, dword ptr ds:[__imp__DispatchMessageA@4]
push edi
mov edi, dword ptr ds:[__imp__TranslateMessage@4]
jmp short loc_7468a0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7468a0:
cmp dword ptr [esp + 010h], 012h
jne short loc_7468b3
mov dword ptr ds:[unk_c17050], 1
jmp short loc_7468c1
loc_7468b3:
lea ecx, [esp + 0Ch]
push ecx
call edi
lea edx, [esp + 0Ch]
push edx
call ebx
loc_7468c1:
push 3
push 0
push 0
push 0
lea eax, [esp + 01Ch]
push eax
call esi
test eax, eax
jne short loc_7468a0
pop edi
pop ebx
loc_7468d6:
pop esi
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
