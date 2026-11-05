.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _isdigit:near
extern _tolower:near
extern unk_8e37d4:byte
public __forcdecpt
public loc_826ab2
public loc_826abe
public loc_826acc
.text segment byte public use32 'CODE'
__forcdecpt:
push esi
mov esi, dword ptr [esp + 8]
movsx eax, byte ptr [esi]
push eax
call near ptr _tolower
cmp eax, 065h
jmp short loc_826abe
loc_826ab2:
inc esi
movsx eax, byte ptr [esi]
push eax
call near ptr _isdigit
test eax, eax
loc_826abe:
pop ecx
jne short loc_826ab2
mov al, byte ptr [esi]
mov cl, byte ptr ds:[unk_8e37d4]
mov byte ptr [esi], cl
inc esi
loc_826acc:
mov cl, byte ptr [esi]
mov byte ptr [esi], al
mov al, cl
mov cl, byte ptr [esi]
inc esi
test cl, cl
jne short loc_826acc
pop esi
ret
.text ends
end
