.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _specialModelsWSounds:byte
extern unk_8c6948:byte
extern unk_8c694a:byte
extern unk_8c694c:byte
public CPedSound__InitModelSound
public loc_4e4180
public loc_4e41a1
public loc_4e41f0
.text segment byte public use32 'CODE'
CPedSound__InitModelSound:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov ebx, ecx
xor esi, esi
jmp short loc_4e4180
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4e4180:
movsx eax, si
lea eax, [eax + eax*4]
lea ecx, [eax*4 + _specialModelsWSounds]
push ecx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp eax, edi
je short loc_4e41a1
inc esi
cmp si, 02Dh
jl short loc_4e4180
loc_4e41a1:
cmp si, 02Dh
je short loc_4e41f0
movsx eax, si
lea eax, [eax + eax*2]
shl eax, 1
mov cx, word ptr [eax + unk_8c6948]
cmp cx, -1
mov dx, word ptr [eax + unk_8c694a]
mov al, byte ptr [eax + unk_8c694c]
je short loc_4e41f0
cmp dx, -1
je short loc_4e41f0
mov word ptr [ebx + 092h], dx
movzx dx, al
pop edi
pop esi
mov word ptr [ebx + 094h], cx
mov word ptr [ebx + 096h], dx
mov al, 1
pop ebx
ret 4
loc_4e41f0:
pop edi
pop esi
xor al, al
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
