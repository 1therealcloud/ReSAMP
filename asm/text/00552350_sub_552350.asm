.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_552350
public loc_55237d
.text segment byte public use32 'CODE'
_sub_552350:
mov edx, dword ptr [esp + 4]
push ebx
sub edx, dword ptr [ecx]
mov eax, 02AAAAAABh
imul edx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [ecx + 4]
mov bl, byte ptr [eax + edx*1]
add eax, edx
or bl, 080h
mov byte ptr [eax], bl
cmp edx, dword ptr [ecx + 0Ch]
pop ebx
jge short loc_55237d
mov dword ptr [ecx + 0Ch], edx
loc_55237d:
ret 4
.text ends
end
