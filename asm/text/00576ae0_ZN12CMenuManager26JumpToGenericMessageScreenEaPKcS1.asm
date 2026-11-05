.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CMenuManager17SwitchToNewScreenEa:near
extern aScreens:byte
extern strncpy:near
extern unk_8ce013:byte
extern unk_8ce02e:byte
public _ZN12CMenuManager26JumpToGenericMessageScreenEaPKcS1_
public loc_576b0f
public loc_576b23
.text segment byte public use32 'CODE'
_ZN12CMenuManager26JumpToGenericMessageScreenEaPKcS1_:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push ebx
mov esi, ecx
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
movsx eax, bl
sub eax, 014h
je short loc_576b0f
dec eax
jne short loc_576b23
movsx eax, byte ptr [esi + 015Dh]
imul eax, eax, 0E2h
mov byte ptr [eax + unk_8ce02e], 010h
jmp short loc_576b23
loc_576b0f:
movsx ecx, byte ptr [esi + 015Dh]
imul ecx, ecx, 0E2h
mov byte ptr [ecx + unk_8ce02e], 1
loc_576b23:
movsx eax, byte ptr [esi + 015Dh]
mov edx, dword ptr [esp + 010h]
imul eax, eax, 0E2h
push 8
push edx
add eax, offset aScreens
push eax
call near ptr strncpy
movsx edx, byte ptr [esi + 015Dh]
mov ecx, dword ptr [esp + 020h]
imul edx, edx, 0E2h
push 8
push ecx
add edx, offset unk_8ce013
push edx
call near ptr strncpy
add esp, 018h
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
