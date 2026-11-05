.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?_ValidateExecute@@YAHP6GHXZ@Z:near
extern ?terminate@@YAXXZ:near
extern unk_c9ac74:byte
public ?__CxxUnhandledExceptionFilter@@YGJPAU_EXCEPTION_POINTERS@@@Z
public loc_82ac31
public loc_82ac4e
public loc_82ac50
.text segment byte public use32 'CODE'
?__CxxUnhandledExceptionFilter@@YGJPAU_EXCEPTION_POINTERS@@@Z:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
cmp dword ptr [eax], 0E06D7363h
jne short loc_82ac31
cmp dword ptr [eax + 010h], 3
jne short loc_82ac31
cmp dword ptr [eax + 014h], 019930520h
jne short loc_82ac31
call near ptr ?terminate@@YAXXZ
loc_82ac31:
mov eax, dword ptr ds:[unk_c9ac74]
test eax, eax
je short loc_82ac4e
push eax
call near ptr ?_ValidateExecute@@YAHP6GHXZ@Z
test eax, eax
pop ecx
je short loc_82ac4e
push esi
call dword ptr ds:[unk_c9ac74]
jmp short loc_82ac50
loc_82ac4e:
xor eax, eax
loc_82ac50:
pop esi
ret 4
.text ends
end
