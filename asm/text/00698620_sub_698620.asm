.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
public _sub_698620
public loc_69865a
public loc_698668
public loc_698679
.text segment byte public use32 'CODE'
_sub_698620:
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 014h]
mov byte ptr [edi], 0
mov byte ptr [ebx], 0
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
sub eax, 038Dh
je short loc_69865a
sub eax, 2
jne short loc_698679
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_698679
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 3
jmp short loc_698668
loc_69865a:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_698679
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 3
loc_698668:
jne short loc_698679
mov byte ptr [edi], 1
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_698679
mov byte ptr [ebx], 1
loc_698679:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
