.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e0a8:byte
extern unk_c9e0b8:byte
extern unk_c9e0ba:byte
extern unk_c9e0bb:byte
extern unk_c9e0bc:byte
extern unk_c9e0be:byte
extern unk_c9e0c0:byte
extern unk_c9e9c7:byte
public _sub_403B7D
public loc_403ba3
public loc_403be1
public loc_403c0b
.text segment byte public use32 'CODE'
_sub_403B7D:
push ebp
mov ebp, esp
pushad
push es
push ds
mov ecx, 8
mov esi, dword ptr [ebp + 8]
lea edi, ds:[unk_c9e0a8]
rep movsb
mov esi, 8
cmp dword ptr [ebp + 0Ch], 0
je short loc_403ba3
mov esi, 010h
loc_403ba3:
mov di, word ptr ds:[unk_c9e0b8]
mov bh, byte ptr ds:[unk_c9e0ba]
mov bl, byte ptr ds:[unk_c9e0bb]
mov cx, word ptr ds:[unk_c9e0bc]
mov dx, word ptr ds:[unk_c9e0be]
lea eax, ds:[unk_c9e0a8]
push ebp
lea ebp, ds:[unk_c9e9c7]
call dword ptr [ebp]
cmp ecx, 0
je short loc_403be1
mov esp, dword ptr ds:[unk_c9e0c0]
db 0EBh,09Ah ; jmp 0x403b7b
loc_403be1:
pop ebp
mov ecx, 8
lea esi, ds:[unk_c9e0a8]
mov edi, dword ptr [ebp + 8]
rep movsb
cmp dword ptr [ebp + 0Ch], 0
je short loc_403c0b
mov ecx, 8
lea esi, ds:[unk_c9e0a8]
add esi, 8
mov edi, dword ptr [ebp + 0Ch]
rep movsb
loc_403c0b:
pop eax
mov ds, eax
pop eax
mov es, eax
popad
pop ebp
ret
.text ends
end
