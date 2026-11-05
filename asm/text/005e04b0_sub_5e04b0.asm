.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_4d3a60:near
extern sub_4d41c0:near
public sub_5e04b0
public loc_5e04fb
public loc_5e050e
.text segment byte public use32 'CODE'
sub_5e04b0:
mov eax, dword ptr [ecx + 04D4h]
push esi
push edi
push 0
push eax
call near ptr sub_4d3a60
mov edi, dword ptr [eax + 010h]
mov esi, dword ptr [edi + 4]
push edi
call near ptr sub_4d41c0
mov ax, word ptr [esi + 6]
add esp, 0Ch
test ax, ax
jle short loc_5e050e
mov cl, byte ptr [esi + 4]
mov esi, dword ptr [esi + 8]
movsx eax, ax
shr cl, 1
dec eax
and cl, 1
je short loc_5e04fb
shl eax, 5
fld dword ptr [eax + esi*1 + 018h]
add eax, esi
fsub dword ptr [esi + 018h]
fdiv dword ptr [edi + 010h]
pop edi
pop esi
ret
loc_5e04fb:
lea ecx, [eax + eax*4]
fld dword ptr [esi + ecx*4 + 018h]
lea eax, [esi + ecx*4]
fsub dword ptr [esi + 018h]
fdiv dword ptr [edi + 010h]
pop edi
pop esi
ret
loc_5e050e:
fld dword ptr ds:[fZero]
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
