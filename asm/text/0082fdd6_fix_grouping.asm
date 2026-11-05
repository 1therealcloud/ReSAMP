.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _fix_grouping
public loc_82fdde
public loc_82fdec
public loc_82fded
public loc_82fdf3
public loc_82fdf4
public loc_82fdfa
.text segment byte public use32 'CODE'
_fix_grouping:
xor dl, dl
cmp byte ptr [ecx], dl
je short loc_82fdf3
push ebx
push esi
loc_82fdde:
mov al, byte ptr [ecx]
cmp al, 030h
jl short loc_82fdf4
cmp al, 039h
jg short loc_82fdf4
sub al, 030h
mov byte ptr [ecx], al
loc_82fdec:
inc ecx
loc_82fded:
cmp byte ptr [ecx], dl
jne short loc_82fdde
pop esi
pop ebx
loc_82fdf3:
ret
loc_82fdf4:
cmp al, 03Bh
jne short loc_82fdec
mov eax, ecx
loc_82fdfa:
lea esi, [eax + 1]
mov bl, byte ptr [esi]
mov byte ptr [eax], bl
mov eax, esi
cmp byte ptr [eax], dl
jne short loc_82fdfa
jmp short loc_82fded
.text ends
end
