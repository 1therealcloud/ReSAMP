.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__IsBadWritePtr@8:byte
public ?_ValidateWrite@@YAHPAXI@Z
public loc_832ecb
.text segment byte public use32 'CODE'
?_ValidateWrite@@YAHPAXI@Z:
push esi
push dword ptr [esp + 0Ch]
xor esi, esi
push dword ptr [esp + 0Ch]
inc esi
call dword ptr ds:[__imp__IsBadWritePtr@8]
test eax, eax
je short loc_832ecb
xor esi, esi
loc_832ecb:
mov eax, esi
pop esi
ret
.text ends
end
