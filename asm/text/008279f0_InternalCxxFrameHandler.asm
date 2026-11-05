.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_826f9a:near
extern sub_82780e:near
extern sub_827adf:near
public ___InternalCxxFrameHandler
public loc_827a0d
public loc_827a35
public loc_827a6f
public loc_827a8b
public loc_827a8e
.text segment byte public use32 'CODE'
___InternalCxxFrameHandler:
push ebp
mov ebp, esp
push esi
mov esi, dword ptr [ebp + 018h]
mov eax, dword ptr [esi]
push edi
and eax, 01FFFFFFFh
mov edi, 019930520h
cmp eax, edi
je short loc_827a0d
call near ptr sub_827adf
loc_827a0d:
mov eax, dword ptr [ebp + 8]
test byte ptr [eax + 4], 066h
je short loc_827a35
cmp dword ptr [esi + 4], 0
je short loc_827a8b
cmp dword ptr [ebp + 01Ch], 0
jne short loc_827a8b
push -1
push esi
push dword ptr [ebp + 014h]
push dword ptr [ebp + 0Ch]
call near ptr sub_826f9a
add esp, 010h
jmp short loc_827a8b
loc_827a35:
cmp dword ptr [esi + 0Ch], 0
je short loc_827a8b
cmp dword ptr [eax], 0E06D7363h
jne short loc_827a6f
cmp dword ptr [eax + 014h], edi
jbe short loc_827a6f
mov ecx, dword ptr [eax + 01Ch]
mov ecx, dword ptr [ecx + 8]
test ecx, ecx
je short loc_827a6f
movzx edx, byte ptr [ebp + 024h]
push edx
push dword ptr [ebp + 020h]
push dword ptr [ebp + 01Ch]
push esi
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push eax
call ecx
add esp, 020h
jmp short loc_827a8e
loc_827a6f:
push dword ptr [ebp + 020h]
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 024h]
push esi
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push eax
call near ptr sub_82780e
add esp, 020h
loc_827a8b:
xor eax, eax
inc eax
loc_827a8e:
pop edi
pop esi
pop ebp
ret
.text ends
end
