.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _write_char:near
public _write_string
public loc_827f0f
public loc_827f22
public loc_827f29
.text segment byte public use32 'CODE'
_write_string:
test byte ptr [edi + 0Ch], 040h
push ebx
push esi
mov esi, eax
mov ebx, ecx
je short loc_827f22
cmp dword ptr [edi + 8], 0
jne short loc_827f22
mov eax, dword ptr [esp + 0Ch]
add dword ptr [esi], eax
jmp short loc_827f29
loc_827f0f:
mov al, byte ptr [ebx]
dec dword ptr [esp + 0Ch]
mov ecx, edi
call near ptr _write_char
inc ebx
cmp dword ptr [esi], -1
je short loc_827f29
loc_827f22:
cmp dword ptr [esp + 0Ch], 0
jg short loc_827f0f
loc_827f29:
pop esi
pop ebx
ret
.text ends
end
