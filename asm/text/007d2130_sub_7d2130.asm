.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d2da0:near
extern sub_7d3010:near
public sub_7d2130
public loc_7d21b0
.text segment byte public use32 'CODE'
sub_7d2130:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
test ebp, ebp
je short loc_7d21b0
mov ebx, dword ptr [esp + 010h]
test ebx, ebx
je short loc_7d21b0
push esi
push edi
push 0
push 01000h
push ebx
push ebp
call near ptr sub_7d3010
mov esi, dword ptr [esp + 030h]
push 3
push esi
push ebp
call near ptr sub_7d2da0
lea ecx, [esi + esi*2]
mov esi, dword ptr [esp + 038h]
mov dword ptr [ebp + 0114h], eax
mov edi, eax
mov eax, ecx
add esp, 01Ch
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [esp + 020h]
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 0114h]
pop edi
mov dword ptr [ebx + 010h], ecx
mov word ptr [ebp + 0118h], ax
mov ecx, dword ptr [ebx + 0B8h]
mov word ptr [ebx + 014h], ax
mov eax, dword ptr [ebx + 8]
or ch, 010h
or al, 8
mov dword ptr [ebx + 0B8h], ecx
mov dword ptr [ebx + 8], eax
pop esi
loc_7d21b0:
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
