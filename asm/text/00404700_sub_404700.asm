.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN5CGame8currAreaE:byte
extern _ZN9CIplStore12ms_pQuadTreeE:byte
extern dummy_404660:near
extern sub_4045f0:near
extern sub_404690:near
extern sub_5529f0:near
extern unk_858978:byte
extern unk_8e3ef8:byte
public sub_404700
public loc_40471f
public loc_404725
public loc_40474a
public loc_404759
public loc_40475e
.text segment byte public use32 'CODE'
sub_404700:
mov ecx, dword ptr [esp + 8]
sub esp, 8
cmp ecx, -1
jne short loc_404725
push ecx
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_40471f
movzx ecx, byte ptr [eax + 02Fh]
jmp short loc_404725
loc_40471f:
mov ecx, dword ptr ds:[_ZN5CGame8currAreaE]
loc_404725:
test ecx, ecx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr ds:[unk_8e3ef8], ecx
je short loc_40474a
fld dword ptr [edx + 8]
fcomp dword ptr ds:[unk_858978]
fnstsw ax
test ah, 1
jne short loc_40474a
push offset dummy_404660
jmp short loc_40475e
loc_40474a:
cmp ecx, dword ptr ds:[_ZN5CGame8currAreaE]
jne short loc_404759
push offset sub_4045f0
jmp short loc_40475e
loc_404759:
push offset sub_404690
loc_40475e:
mov ecx, dword ptr [edx + 4]
mov eax, dword ptr [edx]
lea edx, [esp + 4]
mov dword ptr [esp + 8], ecx
mov ecx, dword ptr ds:[_ZN9CIplStore12ms_pQuadTreeE]
push edx
mov dword ptr [esp + 8], eax
call near ptr sub_5529f0
add esp, 8
ret
db 090h
.text ends
end
