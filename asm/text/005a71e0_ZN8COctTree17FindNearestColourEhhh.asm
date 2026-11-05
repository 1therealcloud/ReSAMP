.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern octTreePool:byte
extern unk_bc12e8:byte
public _ZN8COctTree17FindNearestColourEhhh
public loc_5a7200
public loc_5a7231
public loc_5a7237
public loc_5a7257
.text segment byte public use32 'CODE'
_ZN8COctTree17FindNearestColourEhhh:
mov al, byte ptr [ecx + 8]
test al, al
jne short loc_5a7257
mov dl, byte ptr [esp + 4]
push ebx
push esi
mov esi, dword ptr ds:[unk_bc12e8]
push edi
mov edi, dword ptr ds:[octTreePool]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5a7200:
xor eax, eax
xor ebx, ebx
mov bl, byte ptr [esp + 014h]
mov al, dl
shr ebx, 6
shr eax, 5
and eax, 4
and ebx, 2
add eax, ebx
movzx ebx, byte ptr [esp + 018h]
shr ebx, 7
add eax, ebx
movsx eax, word ptr [ecx + eax*2 + 0Ah]
cmp byte ptr [esi + eax*1], 0
jns short loc_5a7231
xor ecx, ecx
jmp short loc_5a7237
loc_5a7231:
lea ecx, [eax + eax*4]
lea ecx, [edi + ecx*8]
loc_5a7237:
mov al, byte ptr [esp + 014h]
mov bl, byte ptr [esp + 018h]
shl al, 1
mov byte ptr [esp + 014h], al
mov al, byte ptr [ecx + 8]
shl bl, 1
shl dl, 1
test al, al
mov byte ptr [esp + 018h], bl
je short loc_5a7200
pop edi
pop esi
pop ebx
loc_5a7257:
mov eax, dword ptr [ecx + 4]
ret 0Ch
db 090h,090h,090h
.text ends
end
