.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b3cdc:near
extern unk_aa0000:byte
public sub_7b3d05
public loc_7b3d52
public loc_7b3d59
public loc_7b3d5e
public loc_7b3d66
public loc_7b3d68
.text segment byte public use32 'CODE'
sub_7b3d05:
push esi
mov esi, dword ptr [esp + 8]
or esi, dword ptr [esp + 0Ch]
push edi
push esi
mov edi, ecx
call near ptr sub_7b3cdc
test eax, eax
jl short loc_7b3d68
test esi, 02000h
je short loc_7b3d66
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [esp + 014h]
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [ecx + 0Ch]
and eax, 07FFh
or eax, 0B0000000h
sub ecx, 0
je short loc_7b3d5e
dec ecx
je short loc_7b3d59
dec ecx
je short loc_7b3d52
dec ecx
jne short loc_7b3d5e
or eax, 0FF0000h
jmp short loc_7b3d5e
loc_7b3d52:
or eax, offset unk_aa0000
jmp short loc_7b3d5e
loc_7b3d59:
or eax, 0550000h
loc_7b3d5e:
push eax
mov ecx, edi
call near ptr sub_7b3cdc
loc_7b3d66:
xor eax, eax
loc_7b3d68:
pop edi
pop esi
ret 0Ch
.text ends
end
