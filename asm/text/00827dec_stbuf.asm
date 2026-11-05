.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __isatty:near
extern _malloc:near
extern unk_8e2c50:byte
extern unk_8e2c70:byte
extern unk_c9ac4c:byte
extern unk_c9ac6c:byte
public __stbuf
public loc_827e0a
public loc_827e15
public loc_827e56
public loc_827e63
public loc_827e70
.text segment byte public use32 'CODE'
__stbuf:
push esi
mov esi, dword ptr [esp + 8]
push dword ptr [esi + 010h]
call near ptr __isatty
test eax, eax
pop ecx
je short loc_827e70
cmp esi, offset unk_8e2c50
jne short loc_827e0a
xor eax, eax
jmp short loc_827e15
loc_827e0a:
cmp esi, offset unk_8e2c70
jne short loc_827e70
xor eax, eax
inc eax
loc_827e15:
inc dword ptr ds:[unk_c9ac4c]
test word ptr [esi + 0Ch], 010Ch
jne short loc_827e70
push ebx
push edi
lea edi, [eax*4 + unk_c9ac6c]
cmp dword ptr [edi], 0
mov ebx, 01000h
jne short loc_827e56
push ebx
call near ptr _malloc
test eax, eax
pop ecx
mov dword ptr [edi], eax
jne short loc_827e56
lea eax, [esi + 014h]
push 2
mov dword ptr [esi + 8], eax
mov dword ptr [esi], eax
pop eax
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 4], eax
jmp short loc_827e63
loc_827e56:
mov edi, dword ptr [edi]
mov dword ptr [esi + 8], edi
mov dword ptr [esi], edi
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 4], ebx
loc_827e63:
or word ptr [esi + 0Ch], 01102h
pop edi
xor eax, eax
pop ebx
inc eax
pop esi
ret
loc_827e70:
xor eax, eax
pop esi
ret
.text ends
end
