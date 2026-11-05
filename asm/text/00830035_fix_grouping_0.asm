.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _fix_grouping_0
public loc_83003d
public loc_83004b
public loc_83004c
public loc_830052
public loc_830053
public loc_830059
.text segment byte public use32 'CODE'
_fix_grouping_0:
xor dl, dl
cmp byte ptr [ecx], dl
je short loc_830052
push ebx
push esi
loc_83003d:
mov al, byte ptr [ecx]
cmp al, 030h
jl short loc_830053
cmp al, 039h
jg short loc_830053
sub al, 030h
mov byte ptr [ecx], al
loc_83004b:
inc ecx
loc_83004c:
cmp byte ptr [ecx], dl
jne short loc_83003d
pop esi
pop ebx
loc_830052:
ret
loc_830053:
cmp al, 03Bh
jne short loc_83004b
mov eax, ecx
loc_830059:
lea esi, [eax + 1]
mov bl, byte ptr [esi]
mov byte ptr [eax], bl
mov eax, esi
cmp byte ptr [eax], dl
jne short loc_830059
jmp short loc_83004c
.text ends
end
