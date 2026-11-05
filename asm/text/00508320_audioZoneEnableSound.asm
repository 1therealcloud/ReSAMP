.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strcasecmp:near
extern unk_b6dcc4:byte
extern unk_b6dcc8:byte
extern unk_b6dcda:byte
extern unk_b6ebb2:byte
public _audioZoneEnableSound
public loc_508340
public loc_508367
public loc_508374
public loc_508384
public loc_5083ab
public loc_5083b8
.text segment byte public use32 'CODE'
_audioZoneEnableSound:
mov eax, dword ptr ds:[unk_b6dcc8]
push ebx
mov bl, byte ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
xor edi, edi
test eax, eax
jle short loc_508374
mov esi, offset unk_b6ebb2
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_508340:
lea eax, [esi - 0Ah]
push eax
push ebp
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_508367
mov cl, bl
and cl, 1
xor eax, eax
mov ax, word ptr [esi]
movzx dx, cl
and eax, 0FFFFFFFEh
or edx, eax
mov word ptr [esi], dx
loc_508367:
mov eax, dword ptr ds:[unk_b6dcc8]
inc edi
add esi, 01Ch
cmp edi, eax
jl short loc_508340
loc_508374:
mov eax, dword ptr ds:[unk_b6dcc4]
xor edi, edi
test eax, eax
jle short loc_5083b8
mov esi, offset unk_b6dcda
loc_508384:
lea ecx, [esi - 0Ah]
push ecx
push ebp
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5083ab
mov dl, bl
and dl, 1
xor ecx, ecx
mov cx, word ptr [esi]
movzx ax, dl
and ecx, 0FFFFFFFEh
or eax, ecx
mov word ptr [esi], ax
loc_5083ab:
mov eax, dword ptr ds:[unk_b6dcc4]
inc edi
add esi, 018h
cmp edi, eax
jl short loc_508384
loc_5083b8:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h
.text ends
end
