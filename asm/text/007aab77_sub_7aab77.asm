.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b3cdc:near
extern unk_aa0000:byte
public sub_7aab77
public loc_7aabd3
public loc_7aabda
public loc_7aabdf
public loc_7aabe7
public loc_7aabe9
.text segment byte public use32 'CODE'
sub_7aab77:
push esi
mov esi, dword ptr [esp + 8]
or esi, dword ptr [esp + 0Ch]
push edi
push esi
mov edi, ecx
call near ptr sub_7b3cdc
test eax, eax
jl short loc_7aabe9
test esi, 02000h
je short loc_7aabe7
mov eax, dword ptr [edi + 030h]
and eax, 0FFFFh
cmp eax, 0200h
jb short loc_7aabe7
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [esp + 014h]
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [ecx + 0Ch]
and eax, 07FFh
or eax, 0B0000000h
sub ecx, 0
je short loc_7aabdf
dec ecx
je short loc_7aabda
dec ecx
je short loc_7aabd3
dec ecx
jne short loc_7aabdf
or eax, 0FF0000h
jmp short loc_7aabdf
loc_7aabd3:
or eax, offset unk_aa0000
jmp short loc_7aabdf
loc_7aabda:
or eax, 0550000h
loc_7aabdf:
push eax
mov ecx, edi
call near ptr sub_7b3cdc
loc_7aabe7:
xor eax, eax
loc_7aabe9:
pop edi
pop esi
ret 0Ch
.text ends
end
