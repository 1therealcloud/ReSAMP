.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern sub_710bc0:near
extern unk_c6a168:byte
extern unk_c6a16c:byte
public sub_711280
public loc_7112fe
.text segment byte public use32 'CODE'
sub_711280:
push ebx
mov bl, byte ptr [esp + 0Ch]
test bl, bl
push esi
push edi
mov esi, ecx
jbe short loc_7112fe
cmp bl, 2
ja short loc_7112fe
mov edi, dword ptr [esp + 010h]
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov eax, dword ptr [eax + 02Ch]
test eax, eax
je short loc_7112fe
test byte ptr [eax + 7], 4
je short loc_7112fe
mov eax, dword ptr [eax + 020h]
test eax, eax
jle short loc_7112fe
mov word ptr [esi + 4], ax
imul eax, eax, 0Fh
mov dword ptr [esi + 8], eax
lea eax, [eax + eax*2]
shl eax, 2
push 0
push eax
mov dword ptr [esi], edi
mov byte ptr [esi + 6], bl
mov dword ptr [esi + 0Ch], 0
call near ptr _ZN10CMemoryMgr6MallocEj
mov ecx, dword ptr [esi]
add esp, 8
push esi
mov dword ptr [esi + 010h], eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
push esi
push offset unk_c6a16c
push offset unk_c6a168
call near ptr sub_710bc0
add esp, 0Ch
pop edi
mov eax, esi
pop esi
pop ebx
ret 8
loc_7112fe:
pop edi
pop esi
xor eax, eax
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
