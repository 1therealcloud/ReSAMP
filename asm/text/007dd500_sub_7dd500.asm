.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aPhys:byte
extern aUnrecognized_0:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d3510:near
public sub_7dd500
public loc_7dd520
.text segment byte public use32 'CODE'
sub_7dd500:
sub esp, 0Ch
push ebx
mov ebx, dword ptr [esp + 020h]
push esi
mov esi, dword ptr [esp + 018h]
cmp ebx, 2
jl short loc_7dd520
push offset aUnrecognized_0
push esi
call near ptr sub_7d3510
add esp, 8
loc_7dd520:
mov eax, dword ptr [esp + 01Ch]
push 4
mov ecx, eax
mov edx, eax
shr ecx, 018h
mov byte ptr [esp + 0Ch], cl
mov ecx, eax
shr edx, 010h
mov byte ptr [esp + 0Fh], al
mov eax, dword ptr [esp + 024h]
mov byte ptr [esp + 0Dh], dl
mov edx, eax
shr ecx, 8
shr edx, 018h
mov byte ptr [esp + 0Eh], cl
mov byte ptr [esp + 010h], dl
mov ecx, eax
mov edx, eax
mov byte ptr [esp + 013h], al
xor al, al
mov byte ptr [esp + 028h], al
mov byte ptr [esp + 029h], al
mov byte ptr [esp + 02Ah], al
lea eax, [esp + 028h]
shr ecx, 010h
shr edx, 8
push eax
push esi
mov byte ptr [esp + 019h], cl
mov byte ptr [esp + 01Ah], dl
mov byte ptr [esp + 01Ch], bl
mov byte ptr [esp + 033h], 9
call near ptr sub_7d2be0
push 4
push offset aPhys
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aPhys
push esi
call near ptr sub_7d2e30
lea ecx, [esp + 030h]
push 9
push ecx
push esi
call near ptr sub_7d2e30
lea edx, [esp + 03Ch]
push 9
push edx
push esi
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 0110h]
add esp, 040h
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 024h], cl
mov byte ptr [esp + 025h], dl
mov ecx, eax
lea edx, [esp + 024h]
push 4
push edx
shr ecx, 8
push esi
mov byte ptr [esp + 032h], cl
mov byte ptr [esp + 033h], al
call near ptr sub_7d2be0
add esp, 0Ch
pop esi
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
