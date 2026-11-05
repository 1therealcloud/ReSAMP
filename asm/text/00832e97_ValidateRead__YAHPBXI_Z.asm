.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__IsBadReadPtr@8:byte
public ?_ValidateRead@@YAHPBXI@Z
public loc_832eaf
.text segment byte public use32 'CODE'
?_ValidateRead@@YAHPBXI@Z:
push esi
push dword ptr [esp + 0Ch]
xor esi, esi
push dword ptr [esp + 0Ch]
inc esi
call dword ptr ds:[__imp__IsBadReadPtr@8]
test eax, eax
je short loc_832eaf
xor esi, esi
loc_832eaf:
mov eax, esi
pop esi
ret
.text ends
end
