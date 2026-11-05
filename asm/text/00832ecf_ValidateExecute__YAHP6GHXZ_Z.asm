.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__IsBadCodePtr@4:byte
public ?_ValidateExecute@@YAHP6GHXZ@Z
public loc_832ee3
.text segment byte public use32 'CODE'
?_ValidateExecute@@YAHP6GHXZ@Z:
push esi
push dword ptr [esp + 8]
xor esi, esi
inc esi
call dword ptr ds:[__imp__IsBadCodePtr@4]
test eax, eax
je short loc_832ee3
xor esi, esi
loc_832ee3:
mov eax, esi
pop esi
ret
.text ends
end
