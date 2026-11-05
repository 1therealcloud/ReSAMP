.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtGetStringTypeA:near
public ___isctype_mt
public loc_82ab00
public loc_82ab25
public loc_82ab2f
public loc_82ab50
public loc_82ab54
.text segment byte public use32 'CODE'
___isctype_mt:
push ebp
mov ebp, esp
push ecx
mov eax, dword ptr [ebp + 0Ch]
lea ecx, [eax + 1]
cmp ecx, 0100h
mov ecx, dword ptr [ebp + 8]
ja short loc_82ab00
mov ecx, dword ptr [ecx + 048h]
movzx eax, word ptr [ecx + eax*2]
jmp short loc_82ab54
loc_82ab00:
push esi
mov edx, eax
sar edx, 8
push edi
mov edi, dword ptr [ecx + 048h]
movzx esi, dl
test byte ptr [edi + esi*2 + 1], 080h
pop edi
pop esi
je short loc_82ab25
and byte ptr [ebp - 2], 0
push 2
mov byte ptr [ebp - 3], al
mov byte ptr [ebp - 4], dl
pop eax
jmp short loc_82ab2f
loc_82ab25:
and byte ptr [ebp - 3], 0
mov byte ptr [ebp - 4], al
xor eax, eax
inc eax
loc_82ab2f:
push 1
push dword ptr [ecx + 014h]
push dword ptr [ecx + 4]
lea ecx, [ebp + 0Eh]
push ecx
push eax
lea eax, [ebp - 4]
push eax
push 1
call near ptr ___crtGetStringTypeA
add esp, 01Ch
test eax, eax
jne short loc_82ab50
leave
ret
loc_82ab50:
movzx eax, word ptr [ebp + 0Eh]
loc_82ab54:
and eax, dword ptr [ebp + 010h]
leave
ret
.text ends
end
