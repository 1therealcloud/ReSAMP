.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8COctTree8ms_levelE:byte
extern __ftol2:near
extern octTreePool:byte
extern unk_858c54:byte
extern unk_bc12e8:byte
public _ZN8COctTree11FillPaletteEPh
public loc_5a710f
public loc_5a7134
public loc_5a7156
public loc_5a718c
public loc_5a71a0
public loc_5a71bb
public loc_5a71c6
public loc_5a71cc
.text segment byte public use32 'CODE'
_ZN8COctTree11FillPaletteEPh:
push ecx
push esi
mov esi, ecx
cmp byte ptr [esi + 8], 1
push edi
jne near ptr loc_5a718c
mov eax, dword ptr [esi + 01Ch]
fild dword ptr [esi + 01Ch]
test eax, eax
jge short loc_5a710f
fadd dword ptr ds:[unk_858c54]
loc_5a710f:
fidiv dword ptr [esi + 4]
call near ptr __ftol2
mov edi, dword ptr [esp + 010h]
mov ecx, dword ptr ds:[_ZN8COctTree8ms_levelE]
mov byte ptr [edi + ecx*4], al
fild dword ptr [esi + 020h]
mov edx, dword ptr [esi + 020h]
test edx, edx
jge short loc_5a7134
fadd dword ptr ds:[unk_858c54]
loc_5a7134:
fidiv dword ptr [esi + 4]
call near ptr __ftol2
mov ecx, dword ptr ds:[_ZN8COctTree8ms_levelE]
mov byte ptr [edi + ecx*4 + 1], al
fild dword ptr [esi + 024h]
mov edx, dword ptr [esi + 024h]
test edx, edx
jge short loc_5a7156
fadd dword ptr ds:[unk_858c54]
loc_5a7156:
fidiv dword ptr [esi + 4]
call near ptr __ftol2
mov ecx, dword ptr ds:[_ZN8COctTree8ms_levelE]
mov byte ptr [edi + ecx*4 + 2], al
mov edx, dword ptr ds:[_ZN8COctTree8ms_levelE]
mov byte ptr [edi + edx*4 + 3], 080h
mov eax, dword ptr ds:[_ZN8COctTree8ms_levelE]
mov dword ptr [esi + 4], eax
mov eax, dword ptr ds:[_ZN8COctTree8ms_levelE]
inc eax
pop edi
mov dword ptr ds:[_ZN8COctTree8ms_levelE], eax
pop esi
pop ecx
ret 4
loc_5a718c:
push ebx
mov ebx, dword ptr [esp + 014h]
add esi, 0Ah
mov edi, 8
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5a71a0:
mov ax, word ptr [esi]
test ax, ax
jl short loc_5a71cc
mov ecx, dword ptr ds:[unk_bc12e8]
movsx eax, ax
cmp byte ptr [ecx + eax*1], 0
jns short loc_5a71bb
xor ecx, ecx
jmp short loc_5a71c6
loc_5a71bb:
lea edx, [eax + eax*4]
mov eax, dword ptr ds:[octTreePool]
lea ecx, [eax + edx*8]
loc_5a71c6:
mov edx, dword ptr [ecx]
push ebx
call dword ptr [edx + 4]
loc_5a71cc:
add esi, 2
dec edi
jne short loc_5a71a0
pop ebx
pop edi
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
