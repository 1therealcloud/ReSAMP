.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAEAudioChannel__SetReverbAndDepth:near
extern sub_4d8010:near
public sub_4d8da0
public loc_4d8dcf
public loc_4d8de2
public loc_4d8dfb
public loc_4d8e11
public loc_4d8e22
public loc_4d8e24
.text segment byte public use32 'CODE'
sub_4d8da0:
sub esp, 8
push esi
lea eax, [esp + 8]
mov esi, ecx
push eax
lea ecx, [esp + 8]
push ecx
call near ptr sub_4d8010
mov dl, byte ptr [esp + 0Ch]
mov al, byte ptr [esi + 5]
add esp, 8
db 03Ah,0D0h ; cmp dl, al
jne short loc_4d8dcf
mov eax, dword ptr [esp + 8]
cmp eax, dword ptr [esi + 088h]
je short loc_4d8e24
loc_4d8dcf:
push ebx
xor ebx, ebx
cmp word ptr [esi + 08Eh], bx
push edi
jbe short loc_4d8e22
lea edi, [esi + 0E64h]
loc_4d8de2:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_4d8dfb
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr CAEAudioChannel__SetReverbAndDepth
test al, al
jne short loc_4d8e11
loc_4d8dfb:
movzx ecx, word ptr [esi + 08Eh]
inc ebx
add edi, 4
cmp ebx, ecx
jl short loc_4d8de2
pop edi
pop ebx
pop esi
add esp, 8
ret
loc_4d8e11:
mov dl, byte ptr [esp + 0Ch]
mov eax, dword ptr [esp + 010h]
mov byte ptr [esi + 5], dl
mov dword ptr [esi + 088h], eax
loc_4d8e22:
pop edi
pop ebx
loc_4d8e24:
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
