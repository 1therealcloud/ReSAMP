.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __flsbuf:near
public _write_char
public loc_827eaa
public loc_827eba
public loc_827ec6
public loc_827ece
.text segment byte public use32 'CODE'
_write_char:
test byte ptr [ecx + 0Ch], 040h
je short loc_827eaa
cmp dword ptr [ecx + 8], 0
je short loc_827ece
loc_827eaa:
dec dword ptr [ecx + 4]
js short loc_827eba
mov edx, dword ptr [ecx]
mov byte ptr [edx], al
inc dword ptr [ecx]
movzx eax, al
jmp short loc_827ec6
loc_827eba:
movsx eax, al
push ecx
push eax
call near ptr __flsbuf
pop ecx
pop ecx
loc_827ec6:
cmp eax, -1
jne short loc_827ece
or dword ptr [esi], eax
ret
loc_827ece:
inc dword ptr [esi]
ret
.text ends
end
