.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _write_char:near
public _write_multi_char
public loc_827ed9
public loc_827eec
public loc_827ef2
.text segment byte public use32 'CODE'
_write_multi_char:
push ebp
mov ebp, esp
push esi
mov esi, eax
jmp short loc_827eec
loc_827ed9:
mov ecx, dword ptr [ebp + 010h]
mov al, byte ptr [ebp + 8]
dec dword ptr [ebp + 0Ch]
call near ptr _write_char
cmp dword ptr [esi], -1
je short loc_827ef2
loc_827eec:
cmp dword ptr [ebp + 0Ch], 0
jg short loc_827ed9
loc_827ef2:
pop esi
pop ebp
ret
.text ends
end
