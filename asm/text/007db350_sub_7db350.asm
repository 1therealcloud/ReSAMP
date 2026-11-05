.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInvalidSrgbRen:byte
extern aSrgb:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d3510:near
public sub_7db350
public loc_7db36d
.text segment byte public use32 'CODE'
sub_7db350:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 0Ch]
cmp ebx, 4
jl short loc_7db36d
push offset aInvalidSrgbRen
push esi
call near ptr sub_7d3510
add esp, 8
loc_7db36d:
xor al, al
push 4
mov byte ptr [esp + 010h], al
mov byte ptr [esp + 011h], al
mov byte ptr [esp + 012h], al
lea eax, [esp + 010h]
push eax
push esi
mov byte ptr [esp + 01Ch], bl
mov byte ptr [esp + 01Bh], 1
call near ptr sub_7d2be0
push 4
push offset aSrgb
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aSrgb
push esi
call near ptr sub_7d2e30
lea ecx, [esp + 038h]
push 1
push ecx
push esi
call near ptr sub_7d2e30
lea edx, [esp + 044h]
push 1
push edx
push esi
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 0110h]
add esp, 040h
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 0Ch], cl
mov byte ptr [esp + 0Dh], dl
mov ecx, eax
lea edx, [esp + 0Ch]
push 4
push edx
shr ecx, 8
push esi
mov byte ptr [esp + 01Ah], cl
mov byte ptr [esp + 01Bh], al
call near ptr sub_7d2be0
add esp, 0Ch
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
