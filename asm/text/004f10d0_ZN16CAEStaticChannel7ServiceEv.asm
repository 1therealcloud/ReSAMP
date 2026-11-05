.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioChannel12UpdateStatusEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern g_numSoundChannelsUsed:byte
public _ZN16CAEStaticChannel7ServiceEv
public loc_4f1130
public loc_4f1164
public loc_4f117f
public loc_4f1180
public loc_4f11a1
public loc_4f11ae
public loc_4f11ba
public loc_4f11c1
.text segment byte public use32 'CODE'
_ZN16CAEStaticChannel7ServiceEv:
sub esp, 8
push ebp
mov ebp, ecx
mov eax, dword ptr [ebp + 8]
test eax, eax
je near ptr loc_4f11ba
mov cl, byte ptr [ebp + 060h]
test cl, cl
je near ptr loc_4f1180
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edx, dword ptr [ebp + 074h]
push esi
sub ecx, dword ptr [ebp + 070h]
cmp ecx, edx
jbe near ptr loc_4f117f
mov edx, dword ptr [eax]
push 0
push 0
push 0
lea ecx, [esp + 018h]
push ecx
lea ecx, [esp + 018h]
push ecx
mov ecx, dword ptr [ebp + 07Ch]
push ecx
mov ecx, dword ptr [ebp + 078h]
push ecx
push eax
call dword ptr [edx + 02Ch]
xor eax, eax
cmp word ptr [ebp + 080h], ax
jbe short loc_4f1164
push edi
jmp short loc_4f1130
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4f1130:
mov edi, dword ptr [ebp + 084h]
mov ecx, dword ptr [ebp + 07Ch]
mov esi, dword ptr [ebp + 064h]
mov edx, dword ptr [esp + 0Ch]
add esi, edi
mov edi, ecx
imul edi, eax
add edi, edx
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
movzx ecx, word ptr [ebp + 080h]
inc eax
cmp eax, ecx
jl short loc_4f1130
pop edi
loc_4f1164:
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [ebp + 8]
mov edx, dword ptr [eax]
push 0
push 0
push ecx
mov ecx, dword ptr [esp + 014h]
push ecx
push eax
call dword ptr [edx + 04Ch]
mov byte ptr [ebp + 060h], 0
loc_4f117f:
pop esi
loc_4f1180:
mov ecx, ebp
call near ptr _ZN15CAEAudioChannel12UpdateStatusEv
mov al, byte ptr [ebp + 038h]
test al, al
jne short loc_4f11c1
test byte ptr [ebp + 05Ch], 1
jne short loc_4f11c1
mov eax, dword ptr [ebp + 8]
test eax, eax
je short loc_4f11a1
dec dword ptr ds:[g_numSoundChannelsUsed]
loc_4f11a1:
mov eax, dword ptr [ebp + 8]
test eax, eax
je short loc_4f11ae
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_4f11ae:
mov dword ptr [ebp + 8], 0
pop ebp
add esp, 8
ret
loc_4f11ba:
mov dword ptr [ebp + 05Ch], 0
loc_4f11c1:
pop ebp
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
