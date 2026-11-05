.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _xtoa
public loc_835b53
public loc_835b56
public loc_835b66
public loc_835b69
public loc_835b74
.text segment byte public use32 'CODE'
_xtoa:
cmp dword ptr [esp + 8], 0
je short loc_835b53
mov byte ptr [ecx], 02Dh
inc ecx
neg eax
loc_835b53:
push esi
mov esi, ecx
loc_835b56:
xor edx, edx
div dword ptr [esp + 8]
cmp edx, 9
jbe short loc_835b66
add dl, 057h
jmp short loc_835b69
loc_835b66:
add dl, 030h
loc_835b69:
mov byte ptr [ecx], dl
inc ecx
test eax, eax
ja short loc_835b56
and byte ptr [ecx], 0
dec ecx
loc_835b74:
mov dl, byte ptr [esi]
mov al, byte ptr [ecx]
mov byte ptr [ecx], dl
dec ecx
mov byte ptr [esi], al
inc esi
cmp esi, ecx
jb short loc_835b74
pop esi
ret
.text ends
end
