.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22ms_fTimeStepNonClippedE:byte
extern _ZN7CEntity13GetIsOnScreenEv:near
extern sub_4d34f0:near
extern unk_858b38:byte
public sub_535f00
public loc_535f48
public loc_535f72
public loc_535f86
public loc_535f9c
.text segment byte public use32 'CODE'
sub_535f00:
push esi
mov esi, ecx
mov edx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 018h]
and edx, 0FF7FFFFFh
test eax, eax
mov dword ptr [esi + 01Ch], edx
je near ptr loc_535f9c
cmp byte ptr [eax], 2
jne short loc_535f9c
push eax
call near ptr _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump
add esp, 4
test eax, eax
je short loc_535f9c
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 4
jne short loc_535f48
cmp byte ptr [esi + 013Ch], 4
jne short loc_535f48
fld dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
push 1
jmp short loc_535f86
loc_535f48:
test dword ptr [esi + 01Ch], 020000h
jne short loc_535f72
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
xor edx, edx
test al, al
mov eax, dword ptr [esi + 01Ch]
sete dl
shl edx, 011h
xor edx, eax
and edx, 020000h
xor eax, edx
mov dword ptr [esi + 01Ch], eax
loc_535f72:
mov eax, dword ptr [esi + 01Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
shr eax, 011h
not al
and eax, 0FFFFFF01h
push eax
loc_535f86:
fmul dword ptr ds:[unk_858b38]
push ecx
mov ecx, dword ptr [esi + 018h]
fstp dword ptr [esp]
push ecx
call near ptr sub_4d34f0
add esp, 0Ch
loc_535f9c:
pop esi
ret
db 090h,090h
.text ends
end
