.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d14a0
public loc_7d14bd
public loc_7d14ce
.text segment byte public use32 'CODE'
sub_7d14a0:
mov edx, dword ptr [esp + 4]
cmp byte ptr [edx + 9], 010h
jne short loc_7d14ce
xor ecx, ecx
mov eax, dword ptr [esp + 8]
mov cl, byte ptr [edx + 0Ah]
imul ecx, dword ptr [edx]
test ecx, ecx
jbe short loc_7d14ce
push esi
mov esi, ecx
loc_7d14bd:
mov cl, byte ptr [eax]
mov dl, byte ptr [eax + 1]
mov byte ptr [eax], dl
mov byte ptr [eax + 1], cl
add eax, 2
dec esi
jne short loc_7d14bd
pop esi
loc_7d14ce:
ret
db 090h
.text ends
end
