.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8df178:byte
extern unk_8df278:byte
extern unk_8df378:byte
public sub_7d14d0
public loc_7d14f2
public loc_7d14fe
public loc_7d1508
public loc_7d150c
public loc_7d151b
.text segment byte public use32 'CODE'
sub_7d14d0:
mov eax, dword ptr [esp + 4]
push esi
mov dl, byte ptr [eax + 9]
cmp dl, 8
jae short loc_7d151b
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [esp + 0Ch]
add ecx, eax
cmp dl, 1
jne short loc_7d14f2
mov esi, offset unk_8df178
jmp short loc_7d1508
loc_7d14f2:
cmp dl, 2
jne short loc_7d14fe
mov esi, offset unk_8df278
jmp short loc_7d1508
loc_7d14fe:
cmp dl, 4
jne short loc_7d151b
mov esi, offset unk_8df378
loc_7d1508:
cmp eax, ecx
jae short loc_7d151b
loc_7d150c:
xor edx, edx
mov dl, byte ptr [eax]
inc eax
cmp eax, ecx
mov dl, byte ptr [edx + esi*1]
mov byte ptr [eax - 1], dl
jb short loc_7d150c
loc_7d151b:
pop esi
ret
db 090h,090h,090h
.text ends
end
