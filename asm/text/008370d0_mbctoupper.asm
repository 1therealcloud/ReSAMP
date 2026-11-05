.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtLCMapStringA:near
extern __getptd:near
extern sub_83312f:near
extern unk_c9c084:byte
public __mbctoupper
public loc_8370ea
public loc_83713f
public loc_837150
public loc_837152
.text segment byte public use32 'CODE'
__mbctoupper:
push ebp
mov ebp, esp
push ecx
push ecx
call near ptr __getptd
mov eax, dword ptr [eax + 060h]
cmp eax, dword ptr ds:[unk_c9c084]
je short loc_8370ea
call near ptr sub_83312f
loc_8370ea:
push ebx
mov ebx, dword ptr [ebp + 8]
cmp ebx, 0FFh
jbe short loc_83713f
mov ecx, ebx
shr ecx, 8
mov byte ptr [ebp - 4], cl
movzx ecx, cl
mov byte ptr [ebp - 3], bl
test byte ptr [ecx + eax*1 + 01Dh], 4
je short loc_837150
push 1
push dword ptr [eax + 4]
lea ecx, [ebp - 8]
push 2
push ecx
push 2
lea ecx, [ebp - 4]
push ecx
push 0200h
push dword ptr [eax + 0Ch]
call near ptr ___crtLCMapStringA
add esp, 020h
test eax, eax
je short loc_837150
movzx eax, byte ptr [ebp - 8]
movzx ecx, byte ptr [ebp - 7]
shl eax, 8
add eax, ecx
jmp short loc_837152
loc_83713f:
add eax, ebx
test byte ptr [eax + 01Dh], 020h
je short loc_837150
movsx eax, byte ptr [eax + 011Dh]
jmp short loc_837152
loc_837150:
mov eax, ebx
loc_837152:
pop ebx
leave
ret
db 0CCh
.text ends
end
